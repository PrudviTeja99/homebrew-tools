cask "brave-origin" do
  version "1.101.67.0,201.67"
  sha256 arm:          "ad138250a2e36c92d1b2f3a25b60dcd6014c98c583d5e834381fe1b0e2636f57",
         intel:        "e4f25ac33f5fa8aaa45213c5cb244a18b715e3f05665912f2c1614cb07cf0b0b",
         arm64_linux:  "a8aa60f0de9c77f717411b6fc4f381070949f1c4c72f14d1ec5650e9826d8462",
         x86_64_linux: "5bd7a0253c29dd5961969ecac4d78b67f36f96d787b6f4c11404bda9cc64dab8"

  on_macos do
    arch arm: "arm64", intel: "x64"

    folder_arch = on_arch_conditional arm: "-arm64"

    url "https://updates-cdn.bravesoftware.com/sparkle/Brave-Origin/stable#{folder_arch}/#{version.csv.second}/Brave-Origin-#{arch}.dmg"

    livecheck do
      url "https://updates.bravesoftware.com/sparkle/Brave-Origin/stable#{folder_arch}/appcast.xml"
      strategy :sparkle
    end

    depends_on macos: :ventura

    app "Brave Origin.app"

    zap trash: [
          "~/Library/Application Support/BraveSoftware/Brave-Origin",
          "~/Library/Caches/BraveSoftware/Brave-Origin",
          "~/Library/Caches/com.brave.Browser.origin",
          "~/Library/HTTPStorages/com.brave.Browser.origin",
          "~/Library/Preferences/com.brave.Browser.origin.plist",
          "~/Library/Saved Application State/com.brave.Browser.origin.savedState",
        ],
        rmdir: [
          "~/Library/Application Support/BraveSoftware",
          "~/Library/Caches/BraveSoftware",
        ]
  end
  on_linux do
    arch arm: "arm64", intel: "amd64"

    url "https://github.com/brave/brave-browser/releases/download/v#{version.major_minor_patch}/brave-origin-#{version.major_minor_patch}-linux-#{arch}.zip"

    livecheck do
      url "https://github.com/brave/brave-browser/releases"
      regex(/^v?(\d+(?:\.\d+)+)$/i)
      strategy :github_latest
    end

    binary "brave-origin"

    postflight_steps do
      mkdir_p ".local/share/applications", base: :home
      mkdir_p ".local/share/icons/hicolor/256x256/apps", base: :home
      if_path_exists(
        "{{HOMEBREW_PREFIX}}/Homebrew/Library/Taps/prudviteja99/homebrew-tools/icons/brave-origin.png",
      ) do
        copy "{{HOMEBREW_PREFIX}}/Homebrew/Library/Taps/prudviteja99/homebrew-tools/icons/brave-origin.png",
             ".local/share/icons/hicolor/256x256/apps/brave-origin.png",
             target_base: :home
      end
      write_file ".local/share/applications/brave-origin.desktop", <<~EOS, base: :home
        [Desktop Entry]
        Version=1.0
        Type=Application
        Name=Brave Origin
        Comment=Privacy-focused web browser
        Exec={{HOMEBREW_PREFIX}}/bin/brave-origin %U
        Icon=brave-origin
        Terminal=false
        Categories=Network;WebBrowser;
        MimeType=text/html;text/xml;application/xhtml+xml;x-scheme-handler/http;x-scheme-handler/https;
        StartupWMClass=brave-origin
      EOS
    end

    uninstall_postflight_steps do
      remove ".local/share/applications/brave-origin.desktop", base: :home
      remove ".local/share/icons/hicolor/256x256/apps/brave-origin.png", base: :home
    end

    zap trash: [
      "~/.cache/BraveSoftware/Brave-Origin",
      "~/.config/BraveSoftware/Brave-Origin",
    ]
  end

  name "Brave Origin"
  desc "Privacy-focused web browser"
  homepage "https://brave.com/origin"

  auto_updates true
end
