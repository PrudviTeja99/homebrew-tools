cask "yogurt" do
  version "0.3.128"
  sha256 arm:          "cdfe8bb5fc142b6ac7c06a3be69ea945aa99f4e1bbb59164d2f9376432c5a41f",
         intel:        "cdfe8bb5fc142b6ac7c06a3be69ea945aa99f4e1bbb59164d2f9376432c5a41f",
         x86_64_linux: "f2e6ba1cfa6c651710680f22ff5ae9c14cc222b60b6437cf39fa9ced9a3c74ee"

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
