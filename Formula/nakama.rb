# frozen_string_literal: true

# Written by the release workflow of shoootyou/nakama. Do not edit.
require_relative "../lib/shoootyou_github_release_asset_download_strategy"

class Nakama < Formula
  desc "Agents for OpenCode and the installer that copies them into a workspace"
  homepage "https://github.com/shoootyou/nakama"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/851552906", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "ed565a4b66f2254c333fd6d0282c76f64b47a195c6ed94a8ae223a4c733f0cd9"
    else
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/851552902", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "a8a26f781558561b0df542d6290a6701a561195d4b9b0856db3ac202693b76a3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/851552909", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "ff3c75254709ac258df325de4bc1e15fdf617a870115712d404827309362afe8"
    else
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/851552905", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "81d96dc7acbc7113aa043c61ca02d686699582a52045da8f9a797b644598aefd"
    end
  end

  def install
    bin.install "nakama"
  end

  test do
    assert_match "Nakama Installer v#{version}", shell_output("#{bin}/nakama --version")
  end
end
