cask "floorp" do
  version "12.21.4"
  sha256 arm:          "9e87b7d6d00d137e489d14a4eec7150a0ae83c3dca61ad3f7ce3d61480d3a09c",
         intel:        "9e87b7d6d00d137e489d14a4eec7150a0ae83c3dca61ad3f7ce3d61480d3a09c",
         arm64_linux:  "43c356e7ee9c5d68d855a246e6c1a36e010e38c84895359e64c1cac3eaa13d30",
         x86_64_linux: "e25db109d5cb43b848b6302fb1978c043288da94e02cea286fd34a92fedd74fb"

  on_macos do
    url "https://github.com/Floorp-Projects/Floorp/releases/download/v#{version}/floorp-macOS-universal.dmg"

    app "Floorp.app"

    zap trash: [
          "~/Library/Application Support/Floorp",
          "~/Library/Caches/Floorp",
          "~/Library/Caches/Mozilla/updates/Applications/Floorp",
          "~/Library/Preferences/*.floorp.plist",
          "~/Library/Saved Application State/*.floorp.savedState",
        ],
        rmdir: "~/Library/Caches/Mozilla"
  end
  on_linux do
    arch arm: "aarch64", intel: "x86_64"

    url "https://github.com/Floorp-Projects/Floorp/releases/download/v#{version}/floorp-linux-#{arch}.tar.xz"

    binary "floorp/floorp"
    artifact "floorp/browser/chrome/icons/default/default128.png",
             target: "~/.local/share/icons/hicolor/128x128/apps/floorp.png"

    postflight_steps do
      mkdir_p ".local/share/applications", base: :home
      write_file ".local/share/applications/floorp.desktop", <<~EOS, base: :home
        [Desktop Entry]
        Version=1.0
        Type=Application
        Name=Floorp
        Comment=Privacy-focused Firefox-based browser
        Exec={{HOMEBREW_PREFIX}}/bin/floorp %u
        Icon=floorp
        Terminal=false
        Categories=Network;WebBrowser;
        MimeType=text/html;text/xml;application/xhtml+xml;x-scheme-handler/http;x-scheme-handler/https;
        StartupWMClass=floorp
      EOS
    end

    uninstall_postflight_steps do
      remove ".local/share/applications/floorp.desktop", base: :home
    end

    zap trash: [
      "~/.cache/floorp",
      "~/.config/floorp",
      "~/.floorp",
    ]
  end

  name "Floorp browser"
  desc "Privacy-focused Firefox-based browser"
  homepage "https://floorp.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
end
