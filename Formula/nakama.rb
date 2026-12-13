# frozen_string_literal: true

# Written by the release workflow of shoootyou/nakama. Do not edit.
require_relative "../lib/shoootyou_github_release_asset_download_strategy"

class Nakama < Formula
  desc "Agents for OpenCode and the installer that copies them into a workspace"
  homepage "https://github.com/shoootyou/nakama"
  version "0.9.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/876027943", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "2ddd3c877aa2e57ee5c1075d7df634fd73730c6ffe4847d39178fd9e880f43ce"
    else
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/876027940", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "986a98fd863dd99d3a30abd39bd9873b7745c0eb8e30ae43e9c1ca7575105f12"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/876027942", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "17e3bc2b3f4e39df3f9199179de1cb77f7745b7abc5fa0b56148639efefeb4db"
    else
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/876027941", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "de06392ba7743ac4c4fde356db878de7e6dfc9ee6bfa52b2c5058932bf95fe2b"
    end
  end

  def install
    bin.install "nakama"
  end

  test do
    assert_match "Nakama Installer v#{version}", shell_output("#{bin}/nakama --version")
  end
end
