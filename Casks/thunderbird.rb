cask "thunderbird" do
  version "161.0"
  sha256 arm:          "bbeb4b6682efcc8164c1f5d6795e9793839e106bdfd0a8d13ab4e8d8af9f98f4",
         intel:        "bbeb4b6682efcc8164c1f5d6795e9793839e106bdfd0a8d13ab4e8d8af9f98f4",
         x86_64_linux: "dabba4ad768d14d3d840947ed966377a0978e3c16546fe429ac371ca2ae5c055"

  on_macos do
    url "https://download-installer.cdn.mozilla.net/pub/thunderbird/releases/#{version}/mac/en-US/Thunderbird%20#{version}.dmg"

    app "Thunderbird.app"

    uninstall quit: "org.mozilla.thunderbird"

    zap trash: [
          "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/org.mozilla.thunderbird*.sfl*",
          "~/Library/Application Support/Thunderbird",
          "~/Library/Caches/Mozilla/updates/Applications/Thunderbird*",
          "~/Library/Caches/Thunderbird",
          "~/Library/Preferences/org.mozilla.thunderbird*.plist",
          "~/Library/Saved Application State/org.mozilla.thunderbird*.savedState",
          "~/Library/Thunderbird",
        ],
        rmdir: "~/Library/Caches/Mozilla"
  end
  on_linux do
    url "https://download-installer.cdn.mozilla.net/pub/thunderbird/releases/#{version}/linux-x86_64/en-US/thunderbird-#{version}.tar.xz"

    depends_on arch: :x86_64

    binary "thunderbird/thunderbird"
    artifact "thunderbird/chrome/icons/default/default128.png",
             target: "~/.local/share/icons/hicolor/128x128/apps/thunderbird.png"

    postflight_steps do
      mkdir_p ".local/share/applications", base: :home
      write_file ".local/share/applications/thunderbird.desktop", <<~EOS, base: :home
        [Desktop Entry]
        Version=1.0
        Type=Application
        Name=Mozilla Thunderbird
        Comment=Customizable email client
        Exec={{HOMEBREW_PREFIX}}/bin/thunderbird %u
        Icon=thunderbird
        Terminal=false
        Categories=Network;Email;
        MimeType=x-scheme-handler/mailto;
        StartupWMClass=thunderbird
      EOS
    end

    uninstall_postflight_steps do
      remove ".local/share/applications/thunderbird.desktop", base: :home
    end

    zap trash: [
      "~/.cache/glycin",
      "~/.cache/thunderbird",
      "~/.config/.thunderbird",
      "~/.config/mozilla",
      "~/.config/thunderbird",
      "~/.thunderbird",
    ]
  end

  name "Mozilla Thunderbird"
  desc "Customizable email client"
  homepage "https://www.thunderbird.net/en-US/"

  livecheck do
    url "https://product-details.mozilla.org/1.0/thunderbird_versions.json"
    strategy :json do |json|
      json["LATEST_THUNDERBIRD_VERSION"]
    end
  end

  auto_updates true
  conflicts_with cask: "thunderbird@esr"
end
