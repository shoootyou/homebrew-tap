# frozen_string_literal: true

# Run with Homebrew's own Ruby and libraries, after `brew install-bundler-gems --add-groups=formula_test`:
#   brew ruby test/shoootyou_github_release_asset_download_strategy_test.rb
# Nothing reaches the network: GitHub::API.credentials, curl_output and curl_download are stubbed.

require "minitest/autorun"
require "open3"
require "stringio"
require "formulary"
require "utils/github/api"

# This tap's strategy and another tap's with the old shared name in one process, as Homebrew loads two taps.
# Either file can load last, so the collision tests run once per order, each order in its own process.
LOAD_ORDER_VARIABLE = "HOMEBREW_STRATEGY_TEST_LOAD_ORDER"
LOAD_ORDERS = {
  "other_tap_first" => %w[
    fixtures/other_tap_github_release_asset_download_strategy
    ../lib/shoootyou_github_release_asset_download_strategy
  ],
  "this_tap_first"  => %w[
    ../lib/shoootyou_github_release_asset_download_strategy
    fixtures/other_tap_github_release_asset_download_strategy
  ],
}.freeze
LOAD_ORDER = ENV.fetch(LOAD_ORDER_VARIABLE, "other_tap_first").freeze
LOAD_WARNINGS = begin
  verbose = $VERBOSE
  stderr = $stderr
  $VERBOSE = true
  $stderr = StringIO.new
  LOAD_ORDERS.fetch(LOAD_ORDER).each { |file| require_relative file }
  $stderr.string
ensure
  $VERBOSE = verbose
  $stderr = stderr
end.freeze

class ShoootyouGitHubReleaseAssetDownloadStrategyTest < Minitest::Test
  Strategy = ShoootyouGitHubReleaseAssetDownloadStrategy
  TOKEN = "gho_strategytesttoken0123456789abcdef"
  NAKAMA_FORMULA = File.expand_path("../Formula/nakama.rb", __dir__).freeze
  CurlResult = Struct.new(:stdout, :exit_status) do
    def success? = exit_status.zero?
  end

  def setup
    @credential_reads = 0
    reads = -> { @credential_reads += 1 }
    @original_credentials = GitHub::API.method(:credentials)
    GitHub::API.define_singleton_method(:credentials) do
      reads.call
      TOKEN
    end
  end

  def teardown
    GitHub::API.define_singleton_method(:credentials, @original_credentials)
  end

  # Records every curl call, with the header files read during the call: the strategy deletes them after.
  def stub_curl(strategy, status: "200", name: "asset.tar.gz")
    calls = []
    record = lambda do |kind, args, options|
      headers = args.grep(/\A@/).to_h { |arg| [arg, File.read(arg.delete_prefix("@"))] }
      calls << { kind:, args:, options:, headers: }
    end
    strategy.define_singleton_method(:curl_output) do |*args, **options|
      record.call(:output, args, options)
      CurlResult.new("#{JSON.generate({ "name" => name })}\n#{status}", 0)
    end
    strategy.define_singleton_method(:curl_download) do |*args, **options|
      record.call(:download, args, options)
    end
    calls
  end

  def assert_token_only_in_header_file(call)
    assert_equal ["Authorization: Bearer #{TOKEN}\n"], call[:headers].values
    call[:headers].each_key { |arg| refute_path_exists arg.delete_prefix("@") }
    call[:args].each { |arg| refute_includes arg, TOKEN }
    assert_equal [TOKEN], call[:options][:secrets]
  end

  def assert_downloads_with_token(url, name)
    strategy = Strategy.new(url, "probe", "1.0")
    calls = stub_curl(strategy, name:)

    assert_equal name, strategy.basename.to_s
    strategy.send(:_fetch, url:, resolved_url: url, timeout: nil)

    metadata, download = calls
    assert_equal [:output, :download], calls.map { |call| call[:kind] }
    assert_equal url, metadata[:args].last
    assert_includes metadata[:args], "Accept: application/vnd.github+json"
    assert_equal url, download[:args].first
    assert_includes download[:args], "Accept: application/octet-stream"
    assert_equal strategy.temporary_path, download[:options][:to]
    calls.each { |call| assert_token_only_in_header_file(call) }
  end

  def assert_refused_before_token(url)
    strategy = Strategy.new("https://api.github.com/repos/shoootyou/nakama/releases/assets/1", "probe", "1.0")
    calls = stub_curl(strategy)

    [
      -> { strategy.send(:resolve_url_basename_time_file_size, url) },
      -> { strategy.send(:_fetch, url:, resolved_url: url, timeout: nil) },
    ].each do |entry|
      error = assert_raises(CurlDownloadStrategyError, url) { entry.call }
      assert_match(/url_not_allowed/, error.message, url)
    end
    assert_equal 0, @credential_reads, url
    assert_empty calls, url
  end

  def test_public_release_asset_is_fetched_with_the_token_in_a_header_file
    assert_downloads_with_token("https://api.github.com/repos/shoootyou/litegauge/releases/assets/101",
                                "litegauge_0.1.0_darwin_arm64.tar.gz")
    assert_equal 2, @credential_reads
  end

  def test_private_release_asset_is_fetched_with_the_token_in_a_header_file
    assert_downloads_with_token("https://api.github.com/repos/shoootyou/nakama/releases/assets/102",
                                "nakama-0.2.0-aarch64-apple-darwin.tar.gz")
  end

  def test_refused_private_asset_gives_the_access_denied_message_without_the_token
    %w[401 403 404].each do |status|
      strategy = Strategy.new("https://api.github.com/repos/shoootyou/nakama/releases/assets/103", "probe", "1.0")
      calls = stub_curl(strategy, status:)

      error = assert_raises(CurlDownloadStrategyError, status) { strategy.basename }
      assert_includes error.message, Strategy::ACCESS_DENIED
      refute_includes error.message, TOKEN
      assert_equal [:output], calls.map { |call| call[:kind] }
    end
  end

  def test_another_taps_strategy_with_the_old_name_keeps_its_own_url
    other = "https://api.github.com/repos/example-org/example-app/releases/assets/104"
    nakama = "https://api.github.com/repos/shoootyou/nakama/releases/assets/104"

    assert_match GitHubReleaseAssetDownloadStrategy::ASSET_URL, other
    refute_match GitHubReleaseAssetDownloadStrategy::ASSET_URL, nakama
    assert_match Strategy::ASSET_URL, nakama
    refute_match Strategy::ASSET_URL, other
    refute_operator Strategy, :<=, GitHubReleaseAssetDownloadStrategy
    assert_downloads_with_token(nakama, "nakama-0.2.0-x86_64-apple-darwin.tar.gz")
  end

  def test_loading_both_strategies_redefines_nothing
    refute_match(/already initialized constant|method redefined/, LOAD_WARNINGS)
  end

  def test_collision_tests_pass_with_this_taps_strategy_loaded_first
    skip "this process already loaded this tap's strategy first" if LOAD_ORDER == "this_tap_first"

    collision_tests = %w[
      test_another_taps_strategy_with_the_old_name_keeps_its_own_url
      test_loading_both_strategies_redefines_nothing
    ]
    output, status = Open3.capture2e(
      { LOAD_ORDER_VARIABLE => "this_tap_first" },
      HOMEBREW_BREW_FILE.to_s, "ruby", "--", __FILE__, "--verbose", "--name", "/\\A(#{collision_tests.join("|")})\\z/"
    )
    assert status.success?, output
    assert_match(/^2 runs, \d+ assertions, 0 failures, 0 errors, 0 skips$/, output)
  end

  def test_nakama_formula_resolves_every_platform_to_this_strategy
    urls = [[:macos, true], [:macos, false], [:linux, true], [:linux, false]].map do |os, arm|
      stable = with_arm(arm) do
        Homebrew::SimulateSystem.with(os:, arch: arm ? :arm : :intel) do
          Formulary.from_path(NAKAMA_FORMULA).stable
        end
      end
      assert_same Strategy, stable.using
      assert_instance_of Strategy, stable.downloader
      assert_match Strategy::ASSET_URL, stable.url
      stable.url
    end
    assert_equal 4, urls.uniq.size
  end

  def test_other_hosts_are_refused_before_the_token_is_read
    %w[
      https://github.com/shoootyou/nakama/releases/download/v0.2.0/nakama.tar.gz
      https://api.github.com.evil.test/repos/shoootyou/nakama/releases/assets/1
      http://api.github.com/repos/shoootyou/nakama/releases/assets/1
      https://api.github.com@evil.test/repos/shoootyou/nakama/releases/assets/1
      https://user@api.github.com/repos/shoootyou/nakama/releases/assets/1
      https://api.github.com:8443/repos/shoootyou/nakama/releases/assets/1
      https://api.github.com:443/repos/shoootyou/nakama/releases/assets/1
    ].each { |url| assert_refused_before_token(url) }
  end

  def test_malformed_asset_urls_are_refused_before_the_token_is_read
    base = "https://api.github.com/repos"
    [
      "#{base}/example-org/example-app/releases/assets/1",
      "#{base}/shoootyouu/nakama/releases/assets/1",
      "#{base}/shoootyou/./releases/assets/1",
      "#{base}/shoootyou/../releases/assets/1",
      "#{base}/shoootyou/../example-org/releases/assets/1",
      "#{base}/shoootyou/nakama/releases/assets/latest",
      "#{base}/shoootyou/nakama/releases/assets/",
      "#{base}/shoootyou/nakama/releases/assets",
      "#{base}/shoootyou/nakama/releases/assets/1/extra",
      "#{base}/shoootyou/nakama/releases/assets/1?redirect=https://evil.test",
      "#{base}/shoootyou/nakama/releases/assets/1\n",
    ].each { |url| assert_refused_before_token(url) }
  end

  def test_a_mirror_on_an_unrelated_host_gets_no_token_and_no_request
    url = "https://api.github.com/repos/shoootyou/nakama/releases/assets/105"
    strategy = Strategy.new(url, "probe", "1.0", mirrors: ["https://mirror.evil.test/nakama.tar.gz"])
    calls = stub_curl(strategy)

    mirror = strategy.mirrors.fetch(0)
    assert_raises(CurlDownloadStrategyError) do
      strategy.send(:_fetch, url: mirror, resolved_url: mirror, timeout: nil)
    end
    assert_equal 0, @credential_reads
    assert_empty calls
  end

  private

  # The formula picks its archive with Hardware::CPU.arm?, which SimulateSystem does not change.
  def with_arm(arm)
    original = Hardware::CPU.method(:arm?)
    Hardware::CPU.define_singleton_method(:arm?) { arm }
    yield
  ensure
    Hardware::CPU.define_singleton_method(:arm?, original)
  end
end
