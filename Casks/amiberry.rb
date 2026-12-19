cask "amiberry" do
  version "8.6.0"
  sha256 arm:          "fea13dca34b3a323ea65fee3caa37ad4cd7ac040f38f95686d43aabb6392de6f",
         intel:        "fea13dca34b3a323ea65fee3caa37ad4cd7ac040f38f95686d43aabb6392de6f",
         arm64_linux:  "3d4761ea551704a1b1de4052c92a613f6f7226a63f8df96d133151bbe143a494",
         x86_64_linux: "a4d991ac5163a6927ff725be8187836ed24ac4b59659453a9e0a1d2939591576"

  on_macos do
    url "https://github.com/BlitterStudio/amiberry/releases/download/v#{version}/Amiberry-#{version}-macOS-universal.dmg"

    depends_on macos: :sequoia

    app "Amiberry.app"

    zap :not_required
  end
  on_linux do
    on_arm do
      url "https://github.com/BlitterStudio/amiberry/releases/download/v#{version}/Amiberry-#{version}-aarch64.AppImage"
      app_image "Amiberry-#{version}-aarch64.AppImage", target: "amiberry.AppImage"
    end
    on_intel do
      url "https://github.com/BlitterStudio/amiberry/releases/download/v#{version}/Amiberry-#{version}-x86_64.AppImage"
      app_image "Amiberry-#{version}-x86_64.AppImage", target: "amiberry.AppImage"
    end

    zap trash: [
      "~/.cache/amiberry",
      "~/.config/amiberry",
    ]
  end

  name "Amiberry"
  desc "Amiga emulator"
  homepage "https://amiberry.com/"

  livecheck do
    url "https://github.com/BlitterStudio/amiberry"
    strategy :github_latest
  end
end
