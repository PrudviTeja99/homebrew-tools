cask "floorp" do
  version "12.21.6"
  sha256 arm:          "d6af3595f501371c2f4512abe0f985bc85b067ae8d8ec796da9f62be7e52501d",
         intel:        "d6af3595f501371c2f4512abe0f985bc85b067ae8d8ec796da9f62be7e52501d",
         arm64_linux:  "cbf5642d0b21877b29fb87833da2cf87e60d11e0a992bf925ba91674256a2aef",
         x86_64_linux: "831699e2a04b7a1eefac12740f7b696536b78b32e314daa24c58fe9a81d212e3"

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
