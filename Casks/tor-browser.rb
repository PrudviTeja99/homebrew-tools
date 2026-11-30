cask "tor-browser" do
  version "16.0.3"
  sha256 arm:          "9655e0a29702e60653cbcf5c547858b0fbff95535471ef8d7aa94e6013619e05",
         intel:        "9655e0a29702e60653cbcf5c547858b0fbff95535471ef8d7aa94e6013619e05",
         arm64_linux:  "cb2727303a94cefb831d8bf4452eef9a5b71e3ec0e4d49d8b243c809fb29b070",
         x86_64_linux: "b039d69954c941c3e36fb8139418acad9bc19c11018a9eb6cfcabb5a62fddabe"

  on_macos do
    url "https://www.torproject.org/dist/torbrowser/#{version}/tor-browser-macos-#{version}.dmg"

    livecheck do
      url "https://download.torproject.org/tor-browser-for-desktop/"
      regex(/href=.*?tor-browser(?:-macos)?[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
    end

    app "Tor Browser.app"

    zap trash: [
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/org.mozilla.tor browser.sfl*",
      "~/Library/Application Support/TorBrowser-Data",
      "~/Library/Preferences/org.mozilla.tor browser.plist",
      "~/Library/Preferences/org.torproject.torbrowser.plist",
      "~/Library/Saved Application State/org.torproject.torbrowser.savedState",
    ]
  end
  on_linux do
    arch arm: "aarch64", intel: "x86_64"

    url "https://www.torproject.org/dist/torbrowser/#{version}/tor-browser-linux-#{arch}-#{version}.tar.xz"

    livecheck do
      url "https://download.torproject.org/tor-browser-for-desktop/"
      regex(/href=.*?tor-browser-linux-#{arch}-v?(\d+(?:\.\d+)+)\.tar\.xz/i)
    end

    binary "tor-browser/Browser/start-tor-browser", target: "tor-browser"
    artifact "tor-browser/Browser/browser/chrome/icons/default/default128.png",
             target: "~/.local/share/icons/hicolor/128x128/apps/tor-browser.png"

    postflight_steps do
      mkdir_p ".local/share/applications", base: :home
      write_file ".local/share/applications/tor-browser.desktop", <<~EOS, base: :home
        [Desktop Entry]
        Version=1.0
        Type=Application
        Name=Tor Browser
        Comment=Web browser focusing on security
        Exec={{HOMEBREW_PREFIX}}/bin/tor-browser %u
        Icon=tor-browser
        Terminal=false
        Categories=Network;WebBrowser;Security;
        StartupWMClass=Tor Browser
      EOS
    end

    uninstall_postflight_steps do
      remove ".local/share/applications/tor-browser.desktop", base: :home
    end

    zap trash: "~/.local/share/torbrowser"
  end

  name "Tor Browser"
  desc "Web browser focusing on security"
  homepage "https://www.torproject.org/"

  auto_updates true
  conflicts_with cask: "tor-browser@alpha"
end
