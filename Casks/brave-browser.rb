cask "brave-browser" do
  version "1.101.66.0,201.66"
  sha256 arm:          "05d11a7e9f9aca8e2dc788901dc2cc3ea9b9c9fa891ca3cfc394378f6527e762",
         intel:        "0db52a7fd633880d80923e8ebe0ca0cf6d3baa8ba3bbf309bbd3902f52db5626",
         arm64_linux:  "022cbe6f72bee3e4b41e0c2af7c9961bae212843b2f57c9e66f493e30e55797f",
         x86_64_linux: "349d5d32b32e9ef711321a6774b65ff90e86a8ebc5355dc26b4997462ecaed62"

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
