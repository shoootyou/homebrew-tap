# frozen_string_literal: true

# Written by the release workflow of shoootyou/nakama. Do not edit.
require_relative "../lib/shoootyou_github_release_asset_download_strategy"

class Nakama < Formula
  desc "Agents for OpenCode and the installer that copies them into a workspace"
  homepage "https://github.com/shoootyou/nakama"
  version "1.4.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/941976471", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "147fbe7f5c6d3678d22995dbf2313e02d6fd2e4851f6c094f47a82e39e457621"
    else
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/941976474", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "d478ce019c310f6e8919aba69fefbb83ae3a20c690527536163926a0cfddb291"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/941976466", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "c8ed9b4edf32673368da514c674f95b985dfc9f2b8caf146bf188e9739ea8e26"
    else
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/941976473", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "0146bf98a81062bf6917469202b7d3b2aeea27022a51318ccd2476aa459702b3"
    end
  end

  def install
    bin.install "nakama"
  end

  test do
    assert_match "Nakama Installer v#{version}", shell_output("#{bin}/nakama --version")
  end
end
