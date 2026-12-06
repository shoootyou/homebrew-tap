# frozen_string_literal: true

# Stands for another tap's download strategy with the class name this tap's strategy used to share.
class GitHubReleaseAssetDownloadStrategy < CurlDownloadStrategy
  ASSET_URL = %r{\Ahttps://api\.github\.com/repos/example-org/example-app/releases/assets/\d+\z}
  ASSET_NAME = /\Aexample-app-[a-z0-9-]+\.tar\.gz\z/
  ACCESS_DENIED = "GitHub refused the release asset of example-org/example-app."

  private

  def resolve_url_basename_time_file_size(url, timeout: nil)
    ensure_token_destination!(url)
    super
  end

  def ensure_token_destination!(url)
    return if ASSET_URL.match?(url)

    raise CurlDownloadStrategyError.new(url, "url_not_allowed")
  end
end
