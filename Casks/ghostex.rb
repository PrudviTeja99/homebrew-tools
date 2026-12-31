cask "ghostex" do
  version "15.1.0"
  sha256 arm:          "f2421dd8e519043e39ee73964bb0a6d44e673982720f305aba1d67d263273076",
         intel:        "f2421dd8e519043e39ee73964bb0a6d44e673982720f305aba1d67d263273076",
         arm64_linux:  "5f10bb6fb8d3de2f50515edb487bedb486a2ce7e3ef95d5689362c4dcb7846d4",
         x86_64_linux: "ccaaa9af057b516c22b8172ddeefcce6dc0179280c5468a54d99a4826f551929"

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
