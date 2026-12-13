# frozen_string_literal: true

# Written by the release workflow of shoootyou/nakama. Do not edit.
require_relative "../lib/shoootyou_github_release_asset_download_strategy"

class Nakama < Formula
  desc "Agents for OpenCode and the installer that copies them into a workspace"
  homepage "https://github.com/shoootyou/nakama"
  version "0.9.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/875562835", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "5a7f7e7b1c91fd20ae1dd6f9668a38ee67d2d849d5bdf78e10a58e25c362366f"
    else
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/875562844", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "ba98ca834814f20695461d1bb42302ec02480f3c03410f468dc4ccc642bf22cd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/875562851", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "9e1b982746e97e389223a77675cde32dff25edf0a49c410851fd183f0973be7c"
    else
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/875562838", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "b07aa5c879bffdcc1dc6a35839cba9f6a9ceb180fc82f0067ce9ce3c6b113cab"
    end
  end

  def install
    bin.install "nakama"
  end

  test do
    assert_match "Nakama Installer v#{version}", shell_output("#{bin}/nakama --version")
  end
end
