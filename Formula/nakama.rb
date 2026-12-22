# frozen_string_literal: true

# Written by the release workflow of shoootyou/nakama. Do not edit.
require_relative "../lib/shoootyou_github_release_asset_download_strategy"

class Nakama < Formula
  desc "Agents for OpenCode and the installer that copies them into a workspace"
  homepage "https://github.com/shoootyou/nakama"
  version "1.2.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/924295968", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "e3df1d820c9db1b7247a273e8f30ef84165c062a34784f839f28bb283cc02e52"
    else
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/924295972", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "26ae59d76ad3d8c920438ecb2a65bd2244e1796aed81fcedd09701728fdeccf6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/924295973", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "89ff8740eb11aa749eccd0818edb23a6d8cde1f7e4a1f34786a0e2effd4b54ad"
    else
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/924295970", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "30e574e911fbe3a69172c0364476a148ca35ffa33b35e753e1fbd8aeadddb58a"
    end
  end

  def install
    bin.install "nakama"
  end

  test do
    assert_match "Nakama Installer v#{version}", shell_output("#{bin}/nakama --version")
  end
end
