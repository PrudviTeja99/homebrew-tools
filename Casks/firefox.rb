cask "firefox" do
  version "161.0.1"
  sha256 arm:          "ca0d765e5c4bbf95015aafedafcbfb3a5dfd610cbf3287d84f84e82812e48956",
         intel:        "ca0d765e5c4bbf95015aafedafcbfb3a5dfd610cbf3287d84f84e82812e48956",
         arm64_linux:  "8823be72d0b519f73061d3010728d6eaf2be49ab5c28b310c59cd9efbd391a6d",
         x86_64_linux: "9ea2b36e5d7e5d2b73893d632dee3a74a6d3f35216a2f609b938cb1a8f5f91e9"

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
      "~/.cache/mozilla",
      "~/.cache/mozilla/firefox",
      "~/.config/mozilla",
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
