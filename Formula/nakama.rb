# frozen_string_literal: true

# Written by the release workflow of shoootyou/nakama. Do not edit.
require_relative "../lib/shoootyou_github_release_asset_download_strategy"

class Nakama < Formula
  desc "Agents for OpenCode and the installer that copies them into a workspace"
  homepage "https://github.com/shoootyou/nakama"
  version "0.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/870475576", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "4019d29398acd6c18d39ec4e4a1c237cff07a10a7118863b47ee69e5ff58a270"
    else
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/870475579", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "fca94c5b3cd6f5fd227a4b151e16e6bc1d4190e8c03ae63a10b2d516af4230b5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/870475580", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "6b1a9d9e8b5de3ec0fe2ddbb74304e2fc1655316c3fed141f7a76c6be5cc371d"
    else
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/870475574", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "c8f4e3ab2f6b0637852168d5c48000b7218891923b1f7b58b95e102923ee3c13"
    end
  end

  def install
    bin.install "nakama"
  end

  test do
    assert_match "Nakama Installer v#{version}", shell_output("#{bin}/nakama --version")
  end
end
