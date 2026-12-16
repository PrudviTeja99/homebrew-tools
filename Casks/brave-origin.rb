cask "brave-origin" do
  version "1.101.66.0,201.66"
  sha256 arm:          "ec7b348ef306d5cffd0e94b6efb890c9e19f0c7f19e986db5023e08515beb20f",
         intel:        "e9619708b6cb9d0095d3b0b784086a25d41ba6e12f09967345acd77d6bb6605f",
         arm64_linux:  "4787d8d073f888da8c7693d93bf174988492c94158ed6467d2b0f05490b63866",
         x86_64_linux: "14b8d88b48a7e2b393459b7aae8d8d39d665e0a6480c31b3d3cfac03a03455a8"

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
