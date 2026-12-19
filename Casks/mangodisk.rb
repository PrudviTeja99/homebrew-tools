cask "mangodisk" do
  version "3.0.2"
  sha256 arm:          "da7a065aafff9c5c85ada8445fd6a3b457ea396f7465877efba56274e038bdb6",
         intel:        "da7a065aafff9c5c85ada8445fd6a3b457ea396f7465877efba56274e038bdb6",
         arm64_linux:  "5faa4119d289ed447056b84704566d2ba36460d16a8fbbcfcbb7b6b7206af370",
         x86_64_linux: "24ca96a724139e79c080b0af1ca9621cc3d62e344865996e298dbd7c95c28a8c"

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
