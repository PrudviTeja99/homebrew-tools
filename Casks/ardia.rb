cask "ardia" do
  version "0.2.53"
  sha256 arm:          "69d772f13a2d9bd65282adf2100d49775019e062867654087620f7333f40b4a9",
         intel:        "69d772f13a2d9bd65282adf2100d49775019e062867654087620f7333f40b4a9",
         x86_64_linux: "4f612cd9d0b5d29291292a7399afe04f460d9da4aecb182e39bdef6a9f66e7dd"

  on_macos do
    url "https://github.com/ardia-browser/ardia/releases/download/v#{version}/Ardia-#{version}.dmg"

    livecheck do
      url :url
      regex(/^v?(\d+(?:\.\d+)+)$/i)
    end
    depends_on arch: :arm64
    depends_on macos: :sonoma

    app "Ardia.app"

    zap launchctl: "dev.ardia.hooks",
        trash:     [
          "~/.agents/skills/ardia",
          "~/.claude/skills/ardia",
          "~/.config/ardia",
          "~/.config/opencode/skills/ardia",
          "~/.cursor/skills/ardia",
          "~/.local/bin/ardia",
          "~/Library/Application Support/Ardia",
          "~/Library/Application Support/com.ardia.browser",
          "~/Library/Caches/com.ardia.browser",
          "~/Library/HTTPStorages/com.ardia.browser",
          "~/Library/HTTPStorages/com.ardia.browser.binarycookies",
          "~/Library/Logs/Ardia",
          "~/Library/Preferences/com.ardia.browser.plist",
          "~/Library/Saved Application State/com.ardia.browser.savedState",
          "~/Library/WebKit/com.ardia.browser",
        ]
  end
  on_linux do
    url "https://github.com/ardia-browser/ardia/releases/download/v#{version}/Ardia-#{version}-linux-x64.AppImage"

    livecheck do
      url "https://github.com/ardia-browser/ardia"
      strategy :github_latest
    end

    depends_on arch: :x86_64

    app_image "Ardia-#{version}-linux-x64.AppImage", target: "ardia.AppImage"

    zap trash: [
      "~/.cache/ardia",
      "~/.config/ardia",
    ]
  end

  name "Ardia"
  desc "Chromium-based web browser with a vertical tab sidebar"
  homepage "https://ardia.dev/"

  auto_updates true
end
