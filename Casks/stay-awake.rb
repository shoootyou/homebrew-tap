cask "stay-awake" do
  version "1.2.6"
  sha256 arm:          "f1e58d892cc2ce2ef255d825c9f4ae2cb57f340e8e799c37fd0259fa5ed39fbc",
         x86_64_linux: "cfbaa32f647985ac9254ac51dcf7bcf917dcc017c2c1c3fe90b8285c91489db7"

  on_macos do
    url "https://github.com/shoootyou/stay-awake/releases/download/v#{version}/Stay.Awake_#{version}_aarch64.dmg"

    depends_on arch: :arm64

    app "Stay Awake.app"

    zap trash: [
      "~/Library/Application Support/com.shoootyou.stay-awake",
      "~/Library/Application Support/stay-awake",
      "~/Library/Preferences/com.shoootyou.stay-awake.plist",
    ]
  end
  on_linux do
    url "https://github.com/shoootyou/stay-awake/releases/download/v#{version}/Stay.Awake_#{version}_amd64.deb"

    depends_on arch: :x86_64

    depends_on formula: "dpkg" unless File.executable?("/usr/bin/dpkg-deb")

    artifact "usr/bin/stay-awake", target: "#{HOMEBREW_PREFIX}/bin/stay-awake"
    artifact "usr/share/applications/Stay Awake.desktop",
             target: "~/.local/share/applications/Stay Awake.desktop"

    preflight_steps do
      if_path_exists "/usr/bin/dpkg-deb" do
        run "/usr/bin/dpkg-deb",
            args: ["--extract", "{{staged_path}}/Stay.Awake_{{version}}_amd64.deb", "{{staged_path}}"]
      end
      unless_path_exists "/usr/bin/dpkg-deb" do
        run "{{HOMEBREW_PREFIX}}/opt/dpkg/bin/dpkg-deb",
            args: ["--extract", "{{staged_path}}/Stay.Awake_{{version}}_amd64.deb", "{{staged_path}}"]
      end
      inreplace "usr/share/applications/Stay Awake.desktop", "Exec=stay-awake",
                "Exec={{HOMEBREW_PREFIX}}/bin/stay-awake"
      inreplace "usr/share/applications/Stay Awake.desktop", "Icon=stay-awake",
                "Icon={{staged_path}}/usr/share/icons/hicolor/128x128/apps/stay-awake.png"
    end

    zap trash: [
      "~/.config/autostart/Stay Awake.desktop",
      "~/.config/stay-awake",
      "~/.local/share/com.shoootyou.stay-awake",
    ]

    caveats <<~CAVEATS
      Stay Awake needs libraries that Homebrew does not install.
      On Ubuntu 24.04:
        sudo apt install libwebkit2gtk-4.1-0 libgtk-3-0 libayatana-appindicator3-1 xdotool
      On Fedora:
        sudo dnf install webkit2gtk4.1 gtk3 libayatana-appindicator-gtk3 xdotool
    CAVEATS
  end

  name "Stay Awake"
  desc "Keep your computer awake and active"
  homepage "https://shoootyou.dev/projects/stay-awake/"
end
