# frozen_string_literal: true

require_relative "../lib/shoootyou_github_release_asset_download_strategy"

class Hammer < Formula
  desc "CLI for running Hammer contexts"
  homepage "https://github.com/shoootyou/hammer-project"
  version "3.0.1"

  on_macos do
    on_arm do
      url "https://api.github.com/repos/shoootyou/hammer-project/releases/assets/963724761", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "5829851aad541ced448c085bdc403ae1f753fb9c7b4795b13b37418277bfbf06"
    end
    on_intel do
      url "https://api.github.com/repos/shoootyou/hammer-project/releases/assets/963724760", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "9a11bd1f9dcb0bb1c1fe33d5c86baaa3a949e77e54d58036ab223aa6a23b359a"
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/shoootyou/hammer-project/releases/assets/963724764", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "291e6786b366c5857d519ad688962446bfce42bc7d42584b4a6a2b2eda04f91d"
    end
    on_intel do
      url "https://api.github.com/repos/shoootyou/hammer-project/releases/assets/963724765", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "c7f6d7a7af7a2a86d48e5723202215d12024d18df87c0fb8a574dc0f6a3ea11d"
    end
  end

  def install
    bin.install "hammer"
  end

  test do
    assert_equal "Hammer Configurator #{version}", shell_output("#{bin}/hammer --version").strip
  end
end
