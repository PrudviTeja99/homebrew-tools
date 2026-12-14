cask "ardia" do
  version "0.2.51"
  sha256 arm:          "85647d9d6487763348b51ca028f3a6f64622ceaf8ca4926d095e8474b8cf7790",
         intel:        "85647d9d6487763348b51ca028f3a6f64622ceaf8ca4926d095e8474b8cf7790",
         x86_64_linux: "5f5b687e9dbee9feda1006fb71ed9174f683aeba9d64d5bbf8ffab3ab214c9db"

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
