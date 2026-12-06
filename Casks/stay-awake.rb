cask "stay-awake" do
  version "1.2.2"
  sha256 "371d39f604954b693005e027578767a169b94066a9ba3c2a8c66993ee71ce972"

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
