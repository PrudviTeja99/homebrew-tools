cask "vicinae" do
  version "0.31.2"
  sha256 arm:          "845c0c40ca85c0c2327ee3d7eef669c8ce4e824b24c555bb21d0f1d8f1339820",
         intel:        "845c0c40ca85c0c2327ee3d7eef669c8ce4e824b24c555bb21d0f1d8f1339820",
         arm64_linux:  "782e306bb5c3a4606753c554e691fbefdcd1cb0c404477cb9dc6adf67a4fad9a",
         x86_64_linux: "187de8fa655a67d989ed9076df41a99306cb644ebcbdfdd90f0eefd6d0232b51"

  on_macos do
    url "https://github.com/vicinaehq/vicinae/releases/download/v#{version}/Vicinae.dmg"

    depends_on arch: :arm64
    depends_on macos: :sonoma

    app "Vicinae.app"
    binary "#{appdir}/Vicinae.app/Contents/MacOS/vicinae-cli", target: "vicinae"

    zap trash: [
      "~/.cache/vicinae",
      "~/.config/vicinae",
      "~/.local/share/vicinae",
      "~/.local/state/vicinae",
      "~/Library/Caches/com.vicinaehq.Vicinae",
      "~/Library/Caches/vicinae",
      "~/Library/HTTPStorages/com.vicinaehq.Vicinae",
    ]
  end
  on_linux do
    on_arm do
      url "https://github.com/vicinaehq/vicinae/releases/download/v#{version}/Vicinae-aarch64.AppImage"
      app_image "Vicinae-aarch64.AppImage", target: "vicinae.AppImage"
    end
    on_intel do
      url "https://github.com/vicinaehq/vicinae/releases/download/v#{version}/Vicinae-x86_64.AppImage"
      app_image "Vicinae-x86_64.AppImage", target: "vicinae.AppImage"
    end

    livecheck do
      url "https://github.com/vicinaehq/vicinae"
      strategy :github_latest
    end

    zap trash: [
      "~/.cache/vicinae",
      "~/.config/vicinae",
    ]
  end

  name "Vicinae"
  desc "Application launcher and command palette"
  homepage "https://vicinae.com/"
end
