# frozen_string_literal: true

require_relative "../lib/shoootyou_github_release_asset_download_strategy"

class Hammer < Formula
  desc "CLI for running Hammer contexts"
  homepage "https://github.com/shoootyou/hammer-project"
  version "2.1.0"

  on_macos do
    on_arm do
      url "https://api.github.com/repos/shoootyou/hammer-project/releases/assets/903568512", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "e18a610f13885f2e9ab78735e17b31c184bff2e6d11fd2a535dbec39df7683c3"
    end
    on_intel do
      url "https://api.github.com/repos/shoootyou/hammer-project/releases/assets/903568510", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "2c7934838c5afcd1be152623fb9718e99c153610dcb3621f7de9583d7eff7e5f"
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/shoootyou/hammer-project/releases/assets/903568516", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "15693d03ff11c99ccc18673713543342174d4105694125fd034e023bacd7dbc6"
    end
    on_intel do
      url "https://api.github.com/repos/shoootyou/hammer-project/releases/assets/903568513", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "c860df0fd00302aa78930ab9c78a029a9f2e226fc0e96661f237882057b8d8cf"
    end
  end

  def install
    bin.install "hammer"
  end

  test do
    assert_equal "Hammer Configurator #{version}", shell_output("#{bin}/hammer --version").strip
  end
end
