# frozen_string_literal: true

# Written by the release workflow of shoootyou/nakama. Do not edit.
require_relative "../lib/shoootyou_github_release_asset_download_strategy"

class Nakama < Formula
  desc "Agents for OpenCode and the installer that copies them into a workspace"
  homepage "https://github.com/shoootyou/nakama"
  version "0.9.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/875088109", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "b89f3c70d0f4bf10ace915dce4bde388a836d8d070ac1a9a47fff74aa1603695"
    else
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/875088118", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "6006af4d9a3c6039fac5f54503f260c08dd45777986cd7b6461453eacbb8f3d2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/875088115", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "1eed652500f67356f7be2ca7bdf313adbfe3ac1715d9f0285090e7128449f30d"
    else
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/875088107", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "cf321f2db65d5447a616b396de7fa2e9dacbb5d98806deb216ece6ddd983f65a"
    end
  end

  def install
    bin.install "nakama"
  end

  test do
    assert_match "Nakama Installer v#{version}", shell_output("#{bin}/nakama --version")
  end
end
