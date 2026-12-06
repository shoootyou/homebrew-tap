# frozen_string_literal: true

# Written by the release workflow of shoootyou/nakama. Do not edit.
require_relative "../lib/shoootyou_github_release_asset_download_strategy"

class Nakama < Formula
  desc "Agents for OpenCode and the installer that copies them into a workspace"
  homepage "https://github.com/shoootyou/nakama"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/842385301", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "234bde723de1b8f72367921694fa6aa39a1e567b80059cd7a121795e66bba8c5"
    else
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/842385304", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "a680c16fff0bbddf5e2cabfcd6a89bd21f1afee1ec7145b34d548958f6852e34"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/842385298", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "48b37f0cc330af33c907a6347479ba2e9d425592ca689e4d311f625f175aac57"
    else
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/842385302", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "f8d0c00b3b45c9fc795077e55acc438d5a3e1860e7d96ee80b4cbcde0a2d4bde"
    end
  end

  def install
    bin.install "nakama"
  end

  test do
    assert_match "Nakama Installer v#{version}", shell_output("#{bin}/nakama --version")
  end
end
