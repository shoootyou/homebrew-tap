# frozen_string_literal: true

# Written by the release workflow of shoootyou/nakama. Do not edit.
require_relative "../lib/shoootyou_github_release_asset_download_strategy"

class Nakama < Formula
  desc "Agents for OpenCode and the installer that copies them into a workspace"
  homepage "https://github.com/shoootyou/nakama"
  version "0.10.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/884842085", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "61d7c9c9bf790a6c8f05e0ec3e25d9919e49c408661999e923073791ff978a0a"
    else
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/884842082", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "b22c589beb09f5162154df05dd5f6ad522aabb1a6feee8dacb818379b1e21e22"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/884842083", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "fde2509b9c18c24697a8a4ad118835a9806bf7f877fd26d96d871fa6d2f22359"
    else
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/884842080", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "aa5fa1df1b3f4e41c99659bdd759e11a615549d7d828396bb8010e95d486d5c7"
    end
  end

  def install
    bin.install "nakama"
  end

  test do
    assert_match "Nakama Installer v#{version}", shell_output("#{bin}/nakama --version")
  end
end
