cask "stay-awake" do
  version "1.2.3"
  sha256 "2810be02944282ae258372bf83667ba027652dd6c2c96433f01f2ea947befaed"

  url "https://github.com/shoootyou/stay-awake/releases/download/v#{version}/Stay.Awake_#{version}_aarch64.dmg"
  name "Stay Awake"
  desc "Keep your computer awake and active"
  homepage "https://shoootyou.dev/projects/stay-awake/"

  app "Stay Awake.app"

  zap trash: [
    "~/Library/Application Support/com.shoootyou.stay-awake",
    "~/Library/Preferences/com.shoootyou.stay-awake.plist",
  ]
end
