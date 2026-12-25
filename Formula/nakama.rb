# frozen_string_literal: true

# Written by the release workflow of shoootyou/nakama. Do not edit.
require_relative "../lib/shoootyou_github_release_asset_download_strategy"

class Nakama < Formula
  desc "Agents for OpenCode and the installer that copies them into a workspace"
  homepage "https://github.com/shoootyou/nakama"
  version "1.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/941746942", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "5bd7dd8384874f935212879bfc76fa085da23491a51e02e85d3c26320a5be9ea"
    else
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/941746949", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "a24dbb68ea06504c9f0e17060027a4fa026c9af0b97c6f21b43a342b50c61e57"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/941746947", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "086f5b38f610fb90c5af64f5562543a6875416eb59ebc286af72aa94da858a21"
    else
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/941746940", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "8dcfb3223b6b7ca501a15743943badac36f35027e24202059676d229e930b2a1"
    end
  end

  def install
    bin.install "nakama"
  end

  test do
    assert_match "Nakama Installer v#{version}", shell_output("#{bin}/nakama --version")
  end
end
