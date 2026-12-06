cask "ghostex" do
  version "12.10.1"
  sha256 arm:          "d2db9441232536471f0e4399036a107d4c03c54432b475142a9c81dcb83f8f1b",
         intel:        "d2db9441232536471f0e4399036a107d4c03c54432b475142a9c81dcb83f8f1b",
         arm64_linux:  "17f1fd077e535a27c58f94844b86ea0867983160804e7592f9558c159a4d12b8",
         x86_64_linux: "41e30ef428f2d18d17c7895e8be0d565727a2890b717e0c625b5fb5030bb0fd1"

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
