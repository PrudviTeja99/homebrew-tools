cask "ghostex" do
  version "14.0.0"
  sha256 arm:          "9d6cd27ac09db44e6c343dcf6747eb05ecd0d03fd1e9c55f5bb13293cb25ec66",
         intel:        "9d6cd27ac09db44e6c343dcf6747eb05ecd0d03fd1e9c55f5bb13293cb25ec66",
         arm64_linux:  "a070008669a6d79d365e2605374d3feab6025ab21a81b261ba98fd322655153d",
         x86_64_linux: "64592d0cd2c4b59ea1feda5d938d54a87880635adf20fbdc40347615a46173e6"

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
