# frozen_string_literal: true

# Written by the release workflow of shoootyou/nakama. Do not edit.
require_relative "../lib/shoootyou_github_release_asset_download_strategy"

class Nakama < Formula
  desc "Agents for OpenCode and the installer that copies them into a workspace"
  homepage "https://github.com/shoootyou/nakama"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/839531827", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "d9279ac5d266f8e52ebc8c864e63459d8ce96cd5b16b9898552f88507285b430"
    else
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/839531821", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "16a559d179672b0655e95bdb2833777067407ba37f4ef1fbf15f174f29302d82"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/839531824", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "43e96cd22a283ebd82d6931ebfcc0029111fbf077171987256c0db26585a2578"
    else
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/839531823", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "7669ac49f3a879ac814452574e865018fe3f3b79186fc002329af9c68187dede"
    end
  end

  def install
    bin.install "nakama"
  end

  test do
    assert_match "Nakama Installer v#{version}", shell_output("#{bin}/nakama --version")
  end
end
