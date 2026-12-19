cask "stay-awake" do
  version "1.2.4"
  sha256 "2a5917aef832307a6315d79e71a39ad964fc23dfbcc6e0c58660034107ef2237"

  url "https://github.com/shoootyou/stay-awake/releases/download/v#{version}/Stay.Awake_#{version}_aarch64.dmg"
  name "Stay Awake"
  desc "Keep your computer awake and active"
  homepage "https://shoootyou.dev/projects/stay-awake/"

  depends_on arch: :arm64

  app "Stay Awake.app"

  zap trash: [
    "~/Library/Application Support/com.shoootyou.stay-awake",
    "~/Library/Preferences/com.shoootyou.stay-awake.plist",
  ]
end
