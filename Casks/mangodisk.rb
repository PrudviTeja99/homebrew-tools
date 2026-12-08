cask "mangodisk" do
  version "3.0.0"
  sha256 arm:          "073624faf1dd5b70f9e1627358c3ca4ca999d8bae616cc6cbda4debc773ada17",
         intel:        "073624faf1dd5b70f9e1627358c3ca4ca999d8bae616cc6cbda4debc773ada17",
         arm64_linux:  "eef137f3b4fccbce809dab1bea33d325498c8c6e7e7ba702f2ff5e51858dd2cb",
         x86_64_linux: "648c7a9e6d3a8b014afcf9e2b50cf8c72243947b3049ecd5ec40c7536ea903a2"

  on_macos do
    url "https://github.com/harry0703/MangoDisk/releases/download/v#{version}/MangoDisk-#{version}-macos.dmg"

    app "MangoDisk.app"

    zap trash: [
      "~/Library/Application Support/.app.mangodisk.desktop.installation.lock",
      "~/Library/Application Support/app.mangodisk.desktop",
      "~/Library/Caches/app.mangodisk.desktop",
      "~/Library/HTTPStorages/app.mangodisk.desktop",
      "~/Library/Logs/app.mangodisk.desktop",
      "~/Library/Preferences/app.mangodisk.desktop.plist",
      "~/Library/Saved Application State/app.mangodisk.desktop.savedState",
      "~/Library/WebKit/app.mangodisk.desktop",
    ]
  end
  on_linux do
    on_arm do
      url "https://github.com/harry0703/MangoDisk/releases/download/v#{version}/MangoDisk-#{version}-linux-arm64.AppImage"
      app_image "MangoDisk-#{version}-linux-arm64.AppImage", target: "mangodisk.AppImage"
    end
    on_intel do
      url "https://github.com/harry0703/MangoDisk/releases/download/v#{version}/MangoDisk-#{version}-linux-x64.AppImage"
      app_image "MangoDisk-#{version}-linux-x64.AppImage", target: "mangodisk.AppImage"
    end

    livecheck do
      url "https://github.com/harry0703/MangoDisk"
      strategy :github_latest
    end

    zap trash: [
      "~/.cache/mangodisk",
      "~/.config/mangodisk",
    ]
  end

  name "MangoDisk"
  desc "Disk cleaner and storage analyser"
  homepage "https://mangodisk.app/"

  auto_updates true
end
