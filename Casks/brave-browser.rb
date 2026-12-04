cask "brave-browser" do
  version "1.100.62.0,200.62"
  sha256 arm:          "b49aec1b061a386c57449b8c00271cf88c32c7f77f9fbbb508f2b642748d1316",
         intel:        "5d8444ab4093548f0649ee355ba0bd2d396692d6f4b98bb6ba4d63634df13fdc",
         arm64_linux:  "20b493cccd9ba62796d82abe0a59f762d6c9799d1319f91ad0dc94e762e34e5b",
         x86_64_linux: "8d6af65f564ab5af1570565ed0023714337dba8754ca7b19e2033b2925c04fe8"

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

    folder = on_arch_conditional arm: "stable-arm64", intel: "stable"

    url "https://github.com/brave/brave-browser/releases/download/v#{version.major_minor_patch}/brave-browser-#{version.major_minor_patch}-linux-#{arch}.zip"

    livecheck do
      url "https://updates.bravesoftware.com/sparkle/Brave-Browser/#{folder}/appcast.xml"
      strategy :sparkle do |item|
        "#{item.short_version},#{item.version}"
      end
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
