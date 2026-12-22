cask "brave-origin" do
  version "1.101.68.0,201.68"
  sha256 arm:          "b559137b30272ce0f525c5aeb99aeeb7c58dd182bd5e9b43004c3041b84cce60",
         intel:        "dc619fd1753740f7a4dc49f2e34a3c42d42e527734b9c664a87f73da77d6c458",
         arm64_linux:  "6bf9123fa6b429cef6dd0b69594961c9a9e607ee23cc2372ece61305ee01e533",
         x86_64_linux: "32ceec792f30572b810dd1d7976fa3039e01117ec94e25af6a665c211812177f"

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
