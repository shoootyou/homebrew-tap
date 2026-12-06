# frozen_string_literal: true

# Written by the release workflow of shoootyou/nakama. Do not edit.
require_relative "../lib/shoootyou_github_release_asset_download_strategy"

class Nakama < Formula
  desc "Agents for OpenCode and the installer that copies them into a workspace"
  homepage "https://github.com/shoootyou/nakama"
  version "0.2.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/840309751", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "c1f4077389e97fea591aa0530f39c43237f62098985e44c293679236e6ecd7dc"
    else
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/840309756", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "58c56cc1a84bfc9f727ef62ab3161daccf21ef0c3b940a1413e76e12bb8ab5f0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/840309750", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "850a5cdc3555577c7e042d5fdfd29597e52fbe0e34977de4a6fea172a4786f30"
    else
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/840309745", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "e15269bbc481b8d6be9a5783779c02bee0f1d188cc8297a945d47c4c1dbdbd76"
    end
  end

  def install
    bin.install "nakama"
  end

  test do
    assert_match "Nakama Installer v#{version}", shell_output("#{bin}/nakama --version")
  end
end
