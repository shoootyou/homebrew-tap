# frozen_string_literal: true

# Written by the release workflow of shoootyou/nakama. Do not edit.
require_relative "../lib/shoootyou_github_release_asset_download_strategy"

class Nakama < Formula
  desc "Agents for OpenCode and the installer that copies them into a workspace"
  homepage "https://github.com/shoootyou/nakama"
  version "1.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/907650338", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "128fbb97dce94b4eee8bbf65c1247cc243e2dc62502331b382508c7534e16a60"
    else
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/907650343", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "73ae9a485d2d1dde8a06dfa5bc33a6f9d9a86f45ae4b40d97e3c1aa4491d6fda"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/907650340", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "1e52286631ce56f15aa5921ccb3110cd32d131e1749fbf0d4ad53c89c5089f8d"
    else
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/907650337", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "64c31cb3ab3105adbb3b06b2f8b781a26fc5d38e3cea8c9c95139ca4f46ec67b"
    end
  end

  def install
    bin.install "nakama"
  end

  test do
    assert_match "Nakama Installer v#{version}", shell_output("#{bin}/nakama --version")
  end
end
