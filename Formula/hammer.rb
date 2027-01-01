# frozen_string_literal: true

require_relative "../lib/shoootyou_github_release_asset_download_strategy"

class Hammer < Formula
  desc "CLI for running Hammer contexts"
  homepage "https://github.com/shoootyou/hammer-project"
  version "3.1.1"

  on_macos do
    on_arm do
      url "https://api.github.com/repos/shoootyou/hammer-project/releases/assets/984056100", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "2c10007f12c1c871ffaed21c6d33b662eb20ac976d0216622de02a38761200f8"
    end
    on_intel do
      url "https://api.github.com/repos/shoootyou/hammer-project/releases/assets/984056095", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "e826b16df11caacf4e5de70b16ae51014043674fc73868fb3a8e41974530e867"
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/shoootyou/hammer-project/releases/assets/984056093", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "768d1eafebfe17fab93bf73aa94f46b5edaca4324ed6af069b69f2648a965fbc"
    end
    on_intel do
      url "https://api.github.com/repos/shoootyou/hammer-project/releases/assets/984056097", using: ShoootyouGitHubReleaseAssetDownloadStrategy
      sha256 "4dfc5b85c24eba89fb3fa8dd51857350ce62d217cc9d49fd7778cfd1b8bc105c"
    end
  end

  def install
    bin.install "hammer"
  end

  test do
    assert_equal "Hammer Configurator #{version}", shell_output("#{bin}/hammer --version").strip
  end
end
