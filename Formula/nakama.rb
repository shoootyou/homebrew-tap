# frozen_string_literal: true

# Written by the release workflow of shoootyou/nakama. Do not edit.
require_relative "../lib/shoootyou_github_release_asset_download_strategy"

class Nakama < Formula
  desc "Agents for OpenCode and the installer that copies them into a workspace"
  homepage "https://github.com/shoootyou/nakama"
  version "1.0.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/886737529", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "10c573cd23eb4b1f0298115a360c25c08d880575843b3ee4d1dc8d39111821a3"
    else
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/886737538", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "aa8d5e174861562339774cec8c64e4267307cb9c827df0e1f146a9915e9af017"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/886737541", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "69699af60df3ee5cb53ce94163dfbce704d936a3485a6547f7c0dc1f949f93bc"
    else
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/886737540", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "9b3d5ddedfcbfa6c331d7b4bf3cc763ae334c6c2dc3e4ba6d1b92f3b61a4895d"
    end
  end

  def install
    bin.install "nakama"
  end

  test do
    assert_match "Nakama Installer v#{version}", shell_output("#{bin}/nakama --version")
  end
end
