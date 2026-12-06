cask "vicinae" do
  version "0.31.0"
  sha256 arm:          "0e0cec6e93deee98a55739d01fd3cdbf4cf8ea140277da404adfc7303e0e3268",
         intel:        "0e0cec6e93deee98a55739d01fd3cdbf4cf8ea140277da404adfc7303e0e3268",
         arm64_linux:  "a7eedc2954c6fe2d52fb668d2fb3359356ee0f4928756c6afef59064fbe1bb88",
         x86_64_linux: "7d389d5ec95efcd280a59bb7bb93b2edf568ce08345f78c7862901f42ddb307b"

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
