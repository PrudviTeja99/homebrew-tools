cask "tor-browser" do
  version "16.0.4"
  sha256 arm:          "9c545d60f154ee33f84d293edb026af053a1ed4ef74a5d6a3d5f0b7e479c7ca1",
         intel:        "9c545d60f154ee33f84d293edb026af053a1ed4ef74a5d6a3d5f0b7e479c7ca1",
         arm64_linux:  "ab682eda5be62bc0341e05973c31a5f4b04fb6d7414b5c67482d058953b61c45",
         x86_64_linux: "8c2a2a21b697264e5e6fdd9d0646429db14672d2c0d0b4dae3b5c93dca121855"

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
