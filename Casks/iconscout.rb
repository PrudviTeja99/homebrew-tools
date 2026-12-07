cask "iconscout" do
  version "1.0.6"
  sha256 arm:          "ce9290257210a46c3a2e8f0c584e0b1ff798fa66da0c054258a9848c0deb7ee2",
         intel:        "ce9290257210a46c3a2e8f0c584e0b1ff798fa66da0c054258a9848c0deb7ee2",
         x86_64_linux: "b7784d6a22553f4f145348de565eb1a4ce87b67cd988b8aeabeb6c97b9dbcd03"

  on_macos do
    url "https://github.com/Iconscout/iconscout-app/releases/download/v#{version}/IconScout-#{version}.dmg"

    app "Iconscout.app"

    zap trash: [
      "~/Library/Application Support/Iconscout",
      "~/Library/Caches/com.electron.iconscout",
      "~/Library/Caches/com.electron.iconscout.ShipIt",
      "~/Library/Preferences/com.electron.iconscout.plist",
      "~/Library/Saved Application State/com.electron.iconscout.savedState",
    ]

    caveats do
      requires_rosetta
    end
  end
  on_linux do
    url "https://github.com/Iconscout/iconscout-app/releases/download/v#{version}/IconScout-linux-x64-#{version}.zip"

    depends_on arch: :x86_64

    binary "IconScout-linux-x64/IconScout", target: "iconscout"
    artifact "IconScout-linux-x64/resources/app/src/icon.png",
             target: "~/.local/share/icons/hicolor/192x192/apps/iconscout.png"

    postflight_steps do
      mkdir_p ".local/share/applications", base: :home
      write_file ".local/share/applications/iconscout.desktop", <<~EOS, base: :home
        [Desktop Entry]
        Version=1.0
        Type=Application
        Name=Iconscout
        Comment=Desktop toolbar for Iconscout
        Exec={{HOMEBREW_PREFIX}}/bin/iconscout %U
        Icon=iconscout
        Terminal=false
        Categories=Graphics;Utility;
        StartupWMClass=Iconscout
      EOS
    end

    uninstall_postflight_steps do
      remove ".local/share/applications/iconscout.desktop", base: :home
    end

    zap trash: [
      "~/.cache/iconscout",
      "~/.config/autostart",
      "~/.config/IconScout",
      "~/.config/Iconscout",
    ]
  end

  name "Iconscout"
  desc "Desktop toolbar for Iconscout"
  homepage "https://iconscout.com/"

  livecheck do
    url "https://github.com/Iconscout/iconscout-app"
    strategy :github_latest
  end
end
