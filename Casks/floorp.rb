cask "floorp" do
  version "12.21.3"
  sha256 arm:          "455a419cb4d560335fa07ade6ddc6af7a34fa17bd887a73d8916aa54436a565a",
         intel:        "455a419cb4d560335fa07ade6ddc6af7a34fa17bd887a73d8916aa54436a565a",
         arm64_linux:  "18954dd2f5a76ededde42666e7dbe689e6fb09d6530fe9df4e58fb9dc879f8a6",
         x86_64_linux: "08b0ac1f558dd40e9941ab7a8b6fd5136d8cc27f44e642f78876b10c52644073"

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
