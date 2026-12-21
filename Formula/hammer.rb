# frozen_string_literal: true

require_relative "../lib/shoootyou_github_release_asset_download_strategy"

class Hammer < Formula
  desc "CLI for running Hammer contexts"
  homepage "https://github.com/shoootyou/hammer-project"
  version "2.2.0"

  on_macos do
    on_arm do
      url "https://api.github.com/repos/shoootyou/hammer-project/releases/assets/918329161", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "0207f48037d44bfa0acaf9cbde93a6da7b2bc3f11c21d05583011c37f25a04ca"
    end
    on_intel do
      url "https://api.github.com/repos/shoootyou/hammer-project/releases/assets/918329165", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "19e79f85f625d9cca3f9e866dd1911d7520c96730d46f7acf7252c410806b85c"
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/shoootyou/hammer-project/releases/assets/918329162", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "2788b1b33d091df35f9f9fcb2fde78722bc2f71466bd94171aab9aa1233559bb"
    end
    on_intel do
      url "https://api.github.com/repos/shoootyou/hammer-project/releases/assets/918329180", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "f5acbb9924b610c03d0847d0d81816fb279dba565b402a5276efacde004e3766"
    end
  end

  def install
    bin.install "hammer"
  end

  test do
    assert_equal "Hammer Configurator #{version}", shell_output("#{bin}/hammer --version").strip
  end
end
