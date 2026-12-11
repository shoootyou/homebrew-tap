# frozen_string_literal: true

# Written by the release workflow of shoootyou/nakama. Do not edit.
require_relative "../lib/shoootyou_github_release_asset_download_strategy"

class Nakama < Formula
  desc "Agents for OpenCode and the installer that copies them into a workspace"
  homepage "https://github.com/shoootyou/nakama"
  version "0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/865029541", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "664820def6da4d865e96a13be590aed3717055748df0bf124141fce4ff034f08"
    else
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/865029538", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "ac31c446d54701ba5afc9ab5eafbfd31ea0282129f2a936840820de6fc0705f5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/865029536", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "a56458365b0d4149cf6f51f967a231a708b4c351b0403689fa5b3867ae45b7ad"
    else
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/865029534", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "d13bf9e44182bd38e8902696becf899be7e56af20219c94f1c536eae3308c509"
    end
  end

  def install
    bin.install "nakama"
  end

  test do
    assert_match "Nakama Installer v#{version}", shell_output("#{bin}/nakama --version")
  end
end
