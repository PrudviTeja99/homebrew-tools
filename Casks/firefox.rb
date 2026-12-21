cask "firefox" do
  version "162.0.2"
  sha256 arm:          "ee89a010cdb8febbc9883fa48b690f5c301971a0ea40050920242a50bacb62e6",
         intel:        "ee89a010cdb8febbc9883fa48b690f5c301971a0ea40050920242a50bacb62e6",
         arm64_linux:  "de62283e2f965c2e25a55d51e65842b96da354445abaa22417a1eceee81d5dac",
         x86_64_linux: "3d49013a713e8b3d17782bfc691fc1990f8a29b95c6548b6916b9c7a15106a31"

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
