cask "floorp" do
  version "12.21.5"
  sha256 arm:          "854ad879418d6adb5552b536317a45fec79df635e926ee9d96afa73e2866c03f",
         intel:        "854ad879418d6adb5552b536317a45fec79df635e926ee9d96afa73e2866c03f",
         arm64_linux:  "aa8bc8e643669694a7a21e0005ebc017493106a89e4974c20a55376f521f6fe6",
         x86_64_linux: "b1410d7612e472402e5718f04ae4e4ac6e8b667528d5f00e54bd096b51b595d8"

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
