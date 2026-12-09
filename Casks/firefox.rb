cask "firefox" do
  version "162.0"
  sha256 arm:          "5a4df3dcf430831b698bc5ba95a2bf607a05401aab25630223261e382bcdd536",
         intel:        "5a4df3dcf430831b698bc5ba95a2bf607a05401aab25630223261e382bcdd536",
         arm64_linux:  "33ba86ddbf361fcc55e63dc4133370de2ed2a46d51f7d87bd753936aa54d03ff",
         x86_64_linux: "3cd015b2a42a2ae679680bfc711c3fcc1e18efc76c0c1a91e3a020b5a1747c03"

  on_macos do
    url "https://download-installer.cdn.mozilla.net/pub/firefox/releases/#{version}/mac/en-US/Firefox%20#{version}.dmg"

    app "Firefox.app"
    command_wrapper "firefox",
                    executable: "#{appdir}/Firefox.app/Contents/MacOS/firefox"

    uninstall quit: "org.mozilla.firefox"

    zap trash: [
          "/Library/Logs/DiagnosticReports/firefox_*",
          "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/org.mozilla.firefox.sfl*",
          "~/Library/Application Support/CrashReporter/firefox_*",
          "~/Library/Application Support/Firefox",
          "~/Library/Caches/Firefox",
          "~/Library/Caches/Mozilla/updates/Applications/Firefox",
          "~/Library/Caches/org.mozilla.crashreporter",
          "~/Library/Caches/org.mozilla.firefox",
          "~/Library/Preferences/org.mozilla.crashreporter.plist",
          "~/Library/Preferences/org.mozilla.firefox.plist",
          "~/Library/Saved Application State/org.mozilla.firefox.savedState",
          "~/Library/WebKit/org.mozilla.firefox",
        ],
        rmdir: [
          "~/Library/Application Support/Mozilla",
          "~/Library/Caches/Mozilla",
          "~/Library/Caches/Mozilla/updates",
          "~/Library/Caches/Mozilla/updates/Applications",
        ]
  end
  on_linux do
    arch arm: "aarch64", intel: "x86_64"

    url "https://download-installer.cdn.mozilla.net/pub/firefox/releases/#{version}/linux-#{arch}/en-US/firefox-#{version}.tar.xz"

    binary "firefox/firefox"
    artifact "firefox/browser/chrome/icons/default/default128.png",
             target: "~/.local/share/icons/hicolor/128x128/apps/firefox.png"

    postflight_steps do
      mkdir_p ".local/share/applications", base: :home
      write_file ".local/share/applications/firefox.desktop", <<~EOS, base: :home
        [Desktop Entry]
        Version=1.0
        Type=Application
        Name=Mozilla Firefox
        Comment=Web browser
        Exec={{HOMEBREW_PREFIX}}/bin/firefox %u
        Icon=firefox
        Terminal=false
        Categories=Network;WebBrowser;
        MimeType=text/html;text/xml;application/xhtml+xml;x-scheme-handler/http;x-scheme-handler/https;
        StartupWMClass=firefox
      EOS
    end

    uninstall_postflight_steps do
      remove ".local/share/applications/firefox.desktop", base: :home
    end

    zap trash: [
      "~/.cache/mozilla/firefox",
      "~/.config/mozilla/firefox",
      "~/.mozilla/firefox",
    ]
  end

  name "Mozilla Firefox"
  desc "Web browser"
  homepage "https://www.mozilla.org/firefox/"

  livecheck do
    url "https://product-details.mozilla.org/1.0/firefox_versions.json"
    strategy :json do |json|
      json["LATEST_FIREFOX_VERSION"]
    end
  end

  auto_updates true
  conflicts_with cask: [
    "firefox@beta",
    "firefox@esr",
  ]
end
