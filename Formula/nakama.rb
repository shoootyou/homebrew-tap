# frozen_string_literal: true

# Written by the release workflow of shoootyou/nakama. Do not edit.
require_relative "../lib/github_release_asset_download_strategy"

class Nakama < Formula
  desc "Agents for OpenCode and the installer that copies them into a workspace"
  homepage "https://github.com/shoootyou/nakama"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/836512722", using: GitHubReleaseAssetDownloadStrategy
      sha256 "c1d023ea4c2e190116c4dd60911f7456e0e78cadc7a26087c27fee62a28e7d69"
    else
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/836512724", using: GitHubReleaseAssetDownloadStrategy
      sha256 "d9ff7f99e4d50b1972867c083396f2bdb445bde29dcab2006699a0deba63e2c1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/836512723", using: GitHubReleaseAssetDownloadStrategy
      sha256 "a02c081e8ee0f45ed31d37851bc9c3488cbcc448f15e2a3ed8e40c403cfc6f54"
    else
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/836512726", using: GitHubReleaseAssetDownloadStrategy
      sha256 "1c4572382a501be2154016ccf858911e34b1f174577c0f84c9daef00980a655a"
    end
  end

  def install
    bin.install "nakama"
  end

  test do
    assert_match "Nakama Installer v#{version}", shell_output("#{bin}/nakama --version")
  end
end
