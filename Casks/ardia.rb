cask "ardia" do
  version "0.2.50"
  sha256 arm:          "189fcfa9956186091c94a0517bfae9abdac018b7657085b0d8a19d5ce20c52fa",
         intel:        "189fcfa9956186091c94a0517bfae9abdac018b7657085b0d8a19d5ce20c52fa",
         x86_64_linux: "6a8e202375c0539cd5f475b63183b1db379714e3349c89ad03cc609e9e611745"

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
