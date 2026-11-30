cask "brave-browser" do
  arch arm: "arm64", intel: on_system_conditional(macos: "x64", linux: "amd64")

  version "1.100.59.0,200.59"
  sha256 arm:          "976e78ec17ee5bc5e758acb7a7ece8fbd36ae0134cfd4e523b2f411b4fcefc02",
         intel:        "717ccf8b7aacc31d940c57a59e39ea695be26b6668f64446177dbe938f457f20",
         arm64_linux:  "a532fae8c0244d5476375e3a1a9b8d1edf2d7317978bd376e1206e0f64689933",
         x86_64_linux: "54ef4f65ba3b6fa6ed767820e005d606196fc9b78b65cc6da68cfea2eb7c0a75"

  on_macos do
    folder = on_arch_conditional arm: "stable-arm64", intel: "stable"

    url "https://updates-cdn.bravesoftware.com/sparkle/Brave-Browser/#{folder}/#{version.csv.second}/Brave-Browser-#{arch}.dmg"

    livecheck do
      url "https://updates.bravesoftware.com/sparkle/Brave-Browser/#{folder}/appcast.xml"
      strategy :sparkle
    end

    depends_on macos: :ventura

    app "Brave Browser.app"

    zap trash: [
          "~/Library/Application Support/BraveSoftware/Brave-Browser",
          "~/Library/Caches/BraveSoftware/Brave-Browser",
          "~/Library/Caches/com.brave.Browser",
          "~/Library/HTTPStorages/com.brave.Browser",
          "~/Library/Preferences/com.brave.Browser.plist",
          "~/Library/Saved Application State/com.brave.Browser.savedState",
        ],
        rmdir: [
          "~/Library/Application Support/BraveSoftware",
          "~/Library/Caches/BraveSoftware",
        ]
  end
  on_linux do
    url "https://github.com/brave/brave-browser/releases/download/v#{version.major_minor_patch}/brave-browser-#{version.major_minor_patch}-linux-#{arch}.zip",
        verified: "github.com/brave/brave-browser/"

    livecheck do
      url "https://github.com/brave/brave-browser/releases"
      regex(/^v?(\d+(?:\.\d+)+)$/i)
      strategy :github_latest
    end

    binary "brave", target: "brave-browser"
    artifact "product_logo_128.png",
             target: "~/.local/share/icons/hicolor/128x128/apps/brave-browser.png"

    postflight_steps do
      mkdir_p ".local/share/applications", base: :home
      write_file ".local/share/applications/brave-browser.desktop", <<~EOS, base: :home
        [Desktop Entry]
        Version=1.0
        Type=Application
        Name=Brave
        Comment=Web browser focusing on privacy
        Exec={{HOMEBREW_PREFIX}}/bin/brave-browser %U
        Icon=brave-browser
        Terminal=false
        Categories=Network;WebBrowser;
        MimeType=text/html;text/xml;application/xhtml+xml;x-scheme-handler/http;x-scheme-handler/https;
        StartupWMClass=brave-browser
      EOS
    end

    uninstall_postflight_steps do
      remove ".local/share/applications/brave-browser.desktop", base: :home
    end

    zap trash: [
      "~/.cache/BraveSoftware/Brave-Browser",
      "~/.config/BraveSoftware/Brave-Browser",
    ]
  end

  name "Brave"
  desc "Web browser focusing on privacy"
  homepage "https://brave.com/"

  auto_updates true
end
