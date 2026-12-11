cask "ghostex" do
  version "13.2.0"
  sha256 arm:          "e660792ded5286e31b67f3ac25c860b35f3666a15e5975b1748eaf44688b8345",
         intel:        "e660792ded5286e31b67f3ac25c860b35f3666a15e5975b1748eaf44688b8345",
         arm64_linux:  "0c9b1769d75aa75a095e7260a81c344c06e48c5d5bb63befb77181577a10d846",
         x86_64_linux: "ae564d6d6780499e25dd8737bba889757e8f58d6e1f72b30ae4414ae551b47f6"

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
