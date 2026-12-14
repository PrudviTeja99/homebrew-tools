cask "mangodisk" do
  version "3.0.1"
  sha256 arm:          "68667ee4e9fadda14e7bc37e91f853e78601fb9fbe94520d1fa342273165eeb5",
         intel:        "68667ee4e9fadda14e7bc37e91f853e78601fb9fbe94520d1fa342273165eeb5",
         arm64_linux:  "902d010e97fc324435fd929e70ab743ecb1f3af00971316a6e4dbe4c8396cac9",
         x86_64_linux: "3446fd66558f8b6f04690dc052bf4a32185f5eaa04906b66748ebcdb484d0d6e"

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
