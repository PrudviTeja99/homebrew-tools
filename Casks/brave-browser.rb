cask "brave-browser" do
  version "1.101.68.0,201.68"
  sha256 arm:          "3adb7cb9cf76eb9c4083a8eb763267db2f56bc07709fa9fc0223cec6186d8da9",
         intel:        "e57cb8ed8c843e3f82bc98dc0d0567bed0562e6452c1d86a98e46a8059ed30f2",
         arm64_linux:  "4fd8691ba8d40450ef851c8b98e3a90768e5426d89ec3c370c4376a0af7c1f64",
         x86_64_linux: "16025d66821f88489aea93993f71c5d8136b779d2cce02b4dad3e63694fc9947"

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
