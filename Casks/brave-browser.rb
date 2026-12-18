cask "brave-browser" do
  version "1.101.67.0,201.67"
  sha256 arm:          "2e82fdbc9ffef6fc9d5cc47dc3b7e98dd7b7ad9be71b15a8575a5f16eccac1b9",
         intel:        "f63ae5ceaa10d254261c7022ecb7046cd000e8dcb37e4f5d32e33b5566ab5791",
         arm64_linux:  "cc9927c25f46ab51c3c5b20bbfbb6b0655a90af553fdda71f41f6d026c945437",
         x86_64_linux: "5d4eea4e935fae41d41845c6ec176ebd8faafdc34d40083943d32a3914558062"

  on_macos do
    arch arm: "arm64", intel: "x64"

    folder = on_arch_conditional arm: "stable-arm64", intel: "stable"

    url "https://updates-cdn.bravesoftware.com/sparkle/Brave-Browser/#{folder}/#{version.csv.second}/Brave-Browser-#{arch}.dmg"

    livecheck do
      url "https://updates.bravesoftware.com/sparkle/Brave-Browser/#{folder}/appcast.xml"
      strategy :sparkle
    end

    depends_on macos: :ventura

    app "Brave Browser.app"

    zap trash: [
          "~/Library/Application Support/BraveSoftware/Brave-Browser",
          "~/Library/Caches/BraveSoftware/Brave-Browser",
          "~/Library/Caches/com.brave.Browser",
          "~/Library/HTTPStorages/com.brave.Browser",
          "~/Library/Preferences/com.brave.Browser.plist",
          "~/Library/Saved Application State/com.brave.Browser.savedState",
        ],
        rmdir: [
          "~/Library/Application Support/BraveSoftware",
          "~/Library/Caches/BraveSoftware",
        ]
  end
  on_linux do
    arch arm: "arm64", intel: "amd64"

    url "https://github.com/brave/brave-browser/releases/download/v#{version.major_minor_patch}/brave-browser-#{version.major_minor_patch}-linux-#{arch}.zip"

    livecheck do
      url "https://github.com/brave/brave-browser/releases"
      regex(/^v?(\d+(?:\.\d+)+)$/i)
      strategy :github_latest
    end

    binary "brave", target: "brave-browser"
    artifact "product_logo_128.png",
             target: "~/.local/share/icons/hicolor/128x128/apps/brave-browser.png"

    postflight_steps do
      mkdir_p ".local/share/applications", base: :home
      write_file ".local/share/applications/brave-browser.desktop", <<~EOS, base: :home
        [Desktop Entry]
        Version=1.0
        Type=Application
        Name=Brave
        Comment=Web browser focusing on privacy
        Exec={{HOMEBREW_PREFIX}}/bin/brave-browser %U
        Icon=brave-browser
        Terminal=false
        Categories=Network;WebBrowser;
        StartupWMClass=brave-browser
      EOS
    end

    uninstall_postflight_steps do
      remove ".local/share/applications/brave-browser.desktop", base: :home
    end

    zap trash: [
      "~/.cache/BraveSoftware/Brave-Browser",
      "~/.config/BraveSoftware/Brave-Browser",
    ]
  end

  name "Brave"
  desc "Web browser focusing on privacy"
  homepage "https://brave.com/"

  auto_updates true
end
