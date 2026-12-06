# frozen_string_literal: true

require "fileutils"
require "json"
require "tmpdir"
require "uri"

# Downloads a release asset of a private repository of shoootyou from its API URL, https://api.github.com/repos/shoootyou/<repository>/releases/assets/<id>, with the caller's own GitHub token; any other URL is refused before the token is read.
# shortcut: relies on Homebrew internals as of 7.0.19: it overrides the private CurlDownloadStrategy methods resolve_url_basename_time_file_size and _fetch, passes its headers to curl_output and curl_download, and reads the token through GitHub::API.credentials; remove when Homebrew offers a supported way to download private GitHub release assets. No upstream issue exists to link: Homebrew dropped private-release downloads on purpose.
class ShoootyouGitHubReleaseAssetDownloadStrategy < CurlDownloadStrategy
  ASSET_URL = %r{\Ahttps://api\.github\.com/repos/shoootyou/(?!\.\.?/)[A-Za-z0-9._-]+/releases/assets/\d+\z}
  ASSET_NAME = /\A[a-z0-9][a-z0-9._-]*\.tar\.gz\z/
  ACCESS_DENIED = "GitHub refused the release asset. It belongs to a private repository of `shoootyou`: " \
                  "the GitHub account needs access to that repository, and the token needs the `repo` scope " \
                  "(`gh auth refresh -s repo`). " \
                  "If HOMEBREW_GITHUB_API_TOKEN is set, Homebrew uses it before `gh`: " \
                  "it needs the `repo` scope too, or unset it."

  private

  # Homebrew calls this several times (fetch, cached_location) and once per mirror, so the lookup is memoized per url.
  def resolve_url_basename_time_file_size(url, timeout: nil)
    @resolved_assets ||= {}
    @resolved_assets[url] ||= [url, asset_name(url, timeout:), nil, nil, nil, false]
  end

  # Fetches the API URL itself so curl follows the redirect and drops Authorization on the cross-host hop.
  def _fetch(url:, resolved_url:, timeout:)
    with_authorization_header(url) do |header, token|
      curl_download url, "--header", "Accept: application/octet-stream", "--header", header,
                    to: temporary_path, timeout:, secrets: [token]
    end
  end

  def asset_name(url, timeout:)
    result = with_authorization_header(url) do |header, token|
      curl_output "--header", "Accept: application/vnd.github+json", "--header", header,
                  "--write-out", "\n%{http_code}", url, timeout:, secrets: [token]
    end
    # curl's stderr is never forwarded: under HOMEBREW_CURL_VERBOSE=1 it holds the Authorization header.
    unless result.success?
      raise CurlDownloadStrategyError.new(url, "metadata request failed: curl exit #{result.exit_status}")
    end

    body, _, status = result.stdout.rpartition("\n")
    raise CurlDownloadStrategyError.new(url, ACCESS_DENIED) if %w[401 403 404].include?(status)
    raise CurlDownloadStrategyError.new(url, "HTTP #{status}") unless status == "200"

    parsed = begin
      JSON.parse(body)
    rescue JSON::ParserError
      nil
    end
    name = parsed["name"] if parsed.is_a?(Hash)
    return name if name.is_a?(String) && ASSET_NAME.match?(name)

    raise CurlDownloadStrategyError.new(url, "asset_name_invalid: #{name.inspect}")
  end

  # Yields `@<file>` for curl's --header and the token for `secrets:`; the token never enters argv.
  # `url` is the one the caller is about to request, which is not always the strategy's own url (mirrors).
  def with_authorization_header(url)
    ensure_token_destination!(url)
    token = GitHub::API.credentials
    if token.blank?
      raise CurlDownloadStrategyError.new(
        url, "no GitHub credentials: run `gh auth login` or set HOMEBREW_GITHUB_API_TOKEN"
      )
    end

    dir = Dir.mktmpdir("github-release-asset")
    begin
      file = File.join(dir, "header")
      File.write(file, "Authorization: Bearer #{token}\n", perm: 0o600)
      yield "@#{file}", token
    ensure
      FileUtils.remove_entry(dir)
    end
  end

  # Every token read and curl call goes through with_authorization_header, so this runs before either.
  def ensure_token_destination!(url)
    return if ASSET_URL.match?(url)

    host = begin
      URI(url).host
    rescue URI::InvalidURIError
      nil
    end
    raise CurlDownloadStrategyError.new(
      url,
      "url_not_allowed: only https://api.github.com/repos/shoootyou/<repository>/releases/assets/<id> " \
      "receives a GitHub token (host: #{host || "unparsable"})",
    )
  end
end
