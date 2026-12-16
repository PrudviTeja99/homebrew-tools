cask "vicinae" do
  version "0.31.1"
  sha256 arm:          "cac6a26c85f12ac9ce5437d3a157652e70e715ec5fd7b797d5ac26ae78e6e907",
         intel:        "cac6a26c85f12ac9ce5437d3a157652e70e715ec5fd7b797d5ac26ae78e6e907",
         arm64_linux:  "058fafb2c8362dd2ea4f9d7a2aee35fa935df99b37f0b96f3106cda35ff42f3f",
         x86_64_linux: "e80035ac5b8f93ca75a36101eacf22a2ee9ef9b3c5fae8724efc2295a197227e"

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
