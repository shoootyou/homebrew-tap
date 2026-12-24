# frozen_string_literal: true

# Written by the release workflow of shoootyou/nakama. Do not edit.
require_relative "../lib/shoootyou_github_release_asset_download_strategy"

class Nakama < Formula
  desc "Agents for OpenCode and the installer that copies them into a workspace"
  homepage "https://github.com/shoootyou/nakama"
  version "1.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/935375425", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "19e5b2e97403debc5d44b160590c28026d344c8325419c52f0d38b9479a8dd75"
    else
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/935375432", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "e0354030b0b591811aa7e6a17e11e81aa14892e92cc93c5ec2b2e77592ea6db4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/935375430", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "3b8303347cbee45ae7b3c608416c52d9ff74a875686280863c31940f3fbf25a6"
    else
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/935375423", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "353f02011fb60b19456b6ff444a77d466e3e40a36718684c317a34e6da45b258"
    end
  end

  def install
    bin.install "nakama"
  end

  test do
    assert_match "Nakama Installer v#{version}", shell_output("#{bin}/nakama --version")
  end
end
