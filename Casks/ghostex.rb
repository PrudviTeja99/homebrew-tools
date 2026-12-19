cask "ghostex" do
  version "13.8.0"
  sha256 arm:          "ff3aca18f95002417bd9ef806958ce32c4859da951be61d10129a3ec208c2f86",
         intel:        "ff3aca18f95002417bd9ef806958ce32c4859da951be61d10129a3ec208c2f86",
         arm64_linux:  "69c9529590b72e7ce6c22beb9d530b5a15fe4a993315eae8f3c7ce314ffee4d8",
         x86_64_linux: "2791c8d310575368d9ea7e6e79ab3e6f8359cd7dbb62953f224df321da181c3b"

  on_macos do
    url "https://github.com/maddada/Ghostex/releases/download/v#{version}/ghostex-#{version}-arm64.dmg"

    livecheck do
      url "https://raw.githubusercontent.com/maddada/Ghostex/main/appcast.xml"
      strategy :sparkle, &:short_version
    end
    depends_on arch: :arm64
    depends_on macos: :sequoia

    app "Ghostex.app"
    binary "#{appdir}/Ghostex.app/Contents/Resources/CLI/ghostex"

    uninstall launchctl: [
                "com.madda.ghostex.gxserver",
                "com.madda.ghostex.gxserver-login-recovery",
              ],
              quit:      "com.madda.ghostex.gpui"

    zap trash: [
      "~/.cache/ghostex",
      "~/.config/ghostex",
      "~/.ghostex",
      "~/.local/share/ghostex",
      "~/.local/state/ghostex",
      "~/Library/Application Support/Ghostex",
      "~/Library/Caches/com.madda.ghostex.gpui",
      "~/Library/Caches/com.madda.ghostex.host.editor",
      "~/Library/HTTPStorages/com.madda.ghostex.gpui",
      "~/Library/LaunchAgents/com.madda.ghostex.gxserver.plist",
      "~/Library/Preferences/com.madda.ghostex.gpui.plist",
      "~/Library/Preferences/com.madda.ghostex.host.plist",
      "~/Library/Saved Application State/com.madda.ghostex.gpui.savedState",
      "~/Library/WebKit/com.madda.ghostex.host.editor",
    ]
  end
  on_linux do
    on_arm do
      url "https://github.com/maddada/Ghostex/releases/download/v#{version}/ghostex-#{version}-linux-arm64.AppImage"
      app_image "ghostex-12.11.0-linux-arm64.AppImage", target: "ghostex.AppImage"
    end
    on_intel do
      url "https://github.com/maddada/Ghostex/releases/download/v#{version}/ghostex-#{version}-linux-x64.AppImage"
      app_image "ghostex-12.11.0-linux-x64.AppImage", target: "ghostex.AppImage"
    end

    livecheck do
      url "https://github.com/maddada/Ghostex"
      strategy :github_latest
    end

    zap trash: [
      "~/.cache/ghostex",
      "~/.config/ghostex",
    ]
  end

  name "Ghostex"
  desc "Workspace for running and reviewing multiple CLI coding agents"
  homepage "https://ghostex.dev/"

  auto_updates true
end
