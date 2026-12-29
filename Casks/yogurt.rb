cask "yogurt" do
  version "0.3.127"
  sha256 arm:          "95ccfa50dca21e001dd0d073d81c79bd1562b6667b314b8f075b3f8aaef72070",
         intel:        "95ccfa50dca21e001dd0d073d81c79bd1562b6667b314b8f075b3f8aaef72070",
         x86_64_linux: "ce46a840e6f7aed9bd23de14698b0d4e4b03190e31bd84af918a5149648f80e5"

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
