# frozen_string_literal: true

# Written by the release workflow of shoootyou/nakama. Do not edit.
require_relative "../lib/shoootyou_github_release_asset_download_strategy"

class Nakama < Formula
  desc "Agents for OpenCode and the installer that copies them into a workspace"
  homepage "https://github.com/shoootyou/nakama"
  version "1.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/896573091", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "485f542e05daad86c42f407b1d445908703235e148f46fc6b4b5b5c03ad1f6a7"
    else
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/896573090", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "e8182ba1225da5e3bd61d667b9134dcc09f572c262691051ea67922244f51538"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/896573089", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "7021311b7160061a233a3f12b74c703d5eda2a06c1f03e5b9308b337a858c295"
    else
      url "https://api.github.com/repos/shoootyou/nakama/releases/assets/896573087", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "850e6a923cac9b6c5402d632d6cecc9bd4221290fd45698a483959b724c2c119"
    end
  end

  def install
    bin.install "nakama"
  end

  test do
    assert_match "Nakama Installer v#{version}", shell_output("#{bin}/nakama --version")
  end
end
