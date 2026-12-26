cask "mangodisk" do
  version "3.0.3"
  sha256 arm:          "553e9ca9049fb83a63cca67db7a18e0be634676b81a6f4a30552f73256850003",
         intel:        "553e9ca9049fb83a63cca67db7a18e0be634676b81a6f4a30552f73256850003",
         arm64_linux:  "81311eb2e8bd17fe8b5f0f73dc3ff84fe8db3d7dfe5ad3b134ac114ef88aeb6f",
         x86_64_linux: "4b28746639ef8cc6a4e52343de89299721ad9a5bb24fb400f74ccd2921d61a27"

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
