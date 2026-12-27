cask "yogurt" do
  version "0.3.126"
  sha256 arm:          "1784d6dd563884c6b56be0bbfe38990485ff52c35459abc167d9e145ffc4df85",
         intel:        "1784d6dd563884c6b56be0bbfe38990485ff52c35459abc167d9e145ffc4df85",
         x86_64_linux: "159758a7066e23a674535001378f3e5ba8071c94773858acb247d1f8c0c30761"

  on_macos do
    url "https://github.com/FrigadeHQ/yogurt/releases/download/v#{version}/Yogurt-mac-arm64.dmg"

    depends_on arch: :arm64
    depends_on macos: :sonoma

    app "Yogurt.app"

    zap trash: [
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/so.yogurt.app.sfl*",
      "~/Library/Application Support/Yogurt",
      "~/Library/Caches/so.yogurt.app",
      "~/Library/Caches/so.yogurt.app.ShipIt",
      "~/Library/Caches/yogurt-updater",
      "~/Library/Preferences/so.yogurt.app.plist",
      "~/Library/Saved Application State/so.yogurt.app.savedState",
    ]
  end
  on_linux do
    url "https://github.com/FrigadeHQ/yogurt/releases/download/v#{version}/Yogurt-linux-x86_64-setup.AppImage"

    depends_on arch: :x86_64

    app_image "Yogurt-linux-x86_64-setup.AppImage", target: "yogurt.AppImage"

    zap trash: [
      "~/.cache/yogurt",
      "~/.config/yogurt",
    ]
  end

  name "Yogurt"
  desc "Meeting recorder, transcriber and note taker"
  homepage "https://yogurt.so/"

  livecheck do
    url "https://github.com/FrigadeHQ/yogurt"
    strategy :github_latest
  end

  auto_updates true
end
