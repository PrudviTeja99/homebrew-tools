cask "vicinae" do
  version "0.31.3"
  sha256 arm:          "ad9f28b6be008ad76437ee7f0cbfc4969631e19825fa60a1df519028ec321a68",
         intel:        "ad9f28b6be008ad76437ee7f0cbfc4969631e19825fa60a1df519028ec321a68",
         arm64_linux:  "3b589412cc83535a2e886c2fec218255942652fd606f1508033f7df438630a3c",
         x86_64_linux: "8c021a7ece7c3f0f2e17602b8cbde9a6804c2c27c7a3a65887523171a25aad13"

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
