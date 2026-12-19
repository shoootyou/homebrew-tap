# frozen_string_literal: true

require_relative "../lib/shoootyou_github_release_asset_download_strategy"

class Hammer < Formula
  desc "CLI for running Hammer contexts"
  homepage "https://github.com/shoootyou/hammer-project"
  version "2.1.1"

  on_macos do
    on_arm do
      url "https://api.github.com/repos/shoootyou/hammer-project/releases/assets/908136074", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "ef2feb039915715a40aa5c736834e0471f069451497b6080239a80719cf2714b"
    end
    on_intel do
      url "https://api.github.com/repos/shoootyou/hammer-project/releases/assets/908136077", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "b8bca11051ebdb3963d75e629e11f215a7809a612fc5ae1a73ace97cdc6c33f2"
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/shoootyou/hammer-project/releases/assets/908136083", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "caecf209446c6fabd61da58b45a3b89b3f810528d2dabb7c1dd0854baa3d7864"
    end
    on_intel do
      url "https://api.github.com/repos/shoootyou/hammer-project/releases/assets/908136082", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "333cc241a529de7fabb76901ccb8fd10760eb3a3b4106909e5e8fbffaabb525f"
    end
  end

  def install
    bin.install "hammer"
  end

  test do
    assert_equal "Hammer Configurator #{version}", shell_output("#{bin}/hammer --version").strip
  end
end
