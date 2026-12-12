# frozen_string_literal: true

# Written by the release workflow of shoootyou/nakama. Do not edit.
require_relative "../lib/shoootyou_github_release_asset_download_strategy"

class Nakama < Formula
  desc "Agents for OpenCode and the installer that copies them into a workspace"
  homepage "https://github.com/shoootyou/nakama"
  version "0.7.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/872115774", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "ea7cafafbd2f6db45ba842545870c690245b7cdf0e37e644caeb27a508212923"
    else
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/872115775", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "4be371cc13d5ffbb78f5246f14b1b82d497e99e265b88915b039b0208e01bec6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/872115776", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "d9b58624322bfeafe1559c937966c489798ce1b7d25777d7b2bc9bb523fa6b95"
    else
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/872115773", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "1a3900ea9a33df92006b62671f208f4750654393a05f31bc73344ca58157fc3c"
    end
  end

  def install
    bin.install "nakama"
  end

  test do
    assert_match "Nakama Installer v#{version}", shell_output("#{bin}/nakama --version")
  end
end
