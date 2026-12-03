cask "brave-origin" do
  version "1.100.59.0,200.59"
  sha256 arm:          "0087e265246147a8d8fd46dc880cf07912b58ffcbf375090acda404276f15779",
         intel:        "5de4cdfcf3c31afc43575ad977eff8ac6ee086784a3135d854a82a499ccb214c",
         arm64_linux:  "ddab46f891964af8eacc3da4a84bd7624fb1d35f664fa89157f0a6ee91f61aa2",
         x86_64_linux: "1b07d2dca20d8bc49dc00c9f22e8b9138feb71ca12b450cf8607f7d6497e9ad7"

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
