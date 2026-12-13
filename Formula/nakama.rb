# frozen_string_literal: true

# Written by the release workflow of shoootyou/nakama. Do not edit.
require_relative "../lib/shoootyou_github_release_asset_download_strategy"

class Nakama < Formula
  desc "Agents for OpenCode and the installer that copies them into a workspace"
  homepage "https://github.com/shoootyou/nakama"
  version "0.8.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/874713187", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "716647c810eb0f4cf4c276b4b0c0151f045905c5c06e041223ed34bda0bb9db8"
    else
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/874713191", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "207487ce5697538cb9649425999c43745379ce333706267ba9d8bb2bb14abf11"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/874713190", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "da2e57f11e12645b40631a1c274f01107e633d031b3c1c298a3b91bdde698182"
    else
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/874713188", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "04792fd51484d1a457027f2addd3a6aa4c166ebfd5c9d21e729c79c98032eabc"
    end
  end

  def install
    bin.install "nakama"
  end

  test do
    assert_match "Nakama Installer v#{version}", shell_output("#{bin}/nakama --version")
  end
end
