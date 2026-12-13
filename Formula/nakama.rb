# frozen_string_literal: true

# Written by the release workflow of shoootyou/nakama. Do not edit.
require_relative "../lib/shoootyou_github_release_asset_download_strategy"

class Nakama < Formula
  desc "Agents for OpenCode and the installer that copies them into a workspace"
  homepage "https://github.com/shoootyou/nakama"
  version "0.9.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/876741628", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "d9a85081f87a3683f79a66e492a64a505f34694e3d75a0a9061d0febddd5ec14"
    else
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/876741627", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "042a19803bd01c8a7fa7d08e826aa1d3a51897c3352f99a5033bb66e2fdb04f1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/876741623", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "b2c2fcfde6610bbd14555cbe40df2822a028bdacdc7996b3e5d3f4e5dc28263c"
    else
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/876741621", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "f5cef43cbc4a90cee1b554c8b45c4b4b4ec4ce8fd862b87c8becbd11eb627399"
    end
  end

  def install
    bin.install "nakama"
  end

  test do
    assert_match "Nakama Installer v#{version}", shell_output("#{bin}/nakama --version")
  end
end
