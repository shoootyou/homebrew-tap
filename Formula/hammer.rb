# frozen_string_literal: true

require_relative "../lib/shoootyou_github_release_asset_download_strategy"

class Hammer < Formula
  desc "CLI for running Hammer contexts"
  homepage "https://github.com/shoootyou/hammer-project"
  version "3.0.0"

  on_macos do
    on_arm do
      url "https://api.github.com/repos/shoootyou/hammer-project/releases/assets/922746433", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "fa7c6afb776bbb80c85a02b7dcc5cd639843f958b2e2c0e1c7e13ce441d0bc27"
    end
    on_intel do
      url "https://api.github.com/repos/shoootyou/hammer-project/releases/assets/922746432", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "e868e71b4ff6ab9bbd98d58109de327d853759dda13d3d203f28e471ab0a368f"
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/shoootyou/hammer-project/releases/assets/922746441", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "8f9b22dd5cefa7508cfee74466e1f72f76b42839d9ea16314b8f9d962e46a6ec"
    end
    on_intel do
      url "https://api.github.com/repos/shoootyou/hammer-project/releases/assets/922746439", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "cb7f959f2ace9fe2a43d891f69aac3ddac9368e493b51fd505753563a61aea11"
    end
  end

  def install
    bin.install "hammer"
  end

  test do
    assert_equal "Hammer Configurator #{version}", shell_output("#{bin}/hammer --version").strip
  end
end
