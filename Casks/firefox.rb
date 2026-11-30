cask "firefox" do
  version "161.0"
  sha256 arm:          "e2b270341a46a4d098874957e588e1d9f94b6b963d93877b7f56df5a916ef7fd",
         intel:        "e2b270341a46a4d098874957e588e1d9f94b6b963d93877b7f56df5a916ef7fd",
         arm64_linux:  "b3c2992292efc4a2f7ab6abe2de0ba6e15a482d41813e469c255a2528cacf10a",
         x86_64_linux: "3e9b1e5132d7b53b1ad968c7300281e90e6a0ef57d0656b1516202d686d25733"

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
