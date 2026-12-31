cask "amiberry" do
  version "8.6.2"
  sha256 arm:          "f8453caf6d92dc79ed4f7d796eeaa5bbd2ab65e0517463d4574ace0d4097e8ac",
         intel:        "f8453caf6d92dc79ed4f7d796eeaa5bbd2ab65e0517463d4574ace0d4097e8ac",
         arm64_linux:  "5c913027ff373ad4a6cc6766a7427363790fbb276108964a3ee8ccf4b1a3fa4b",
         x86_64_linux: "c67e1419967266020d3ff316b597891f62bf9f2f69c4091654115ca14b71e1c1"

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
