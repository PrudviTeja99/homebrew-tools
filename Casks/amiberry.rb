cask "amiberry" do
  version "8.5.0"
  sha256 arm:          "002bb71af68a86a23c2779258248af71683c6a56caf74cf716e40081b5df9e7a",
         intel:        "002bb71af68a86a23c2779258248af71683c6a56caf74cf716e40081b5df9e7a",
         arm64_linux:  "2b9f623293edf34721f6dc81b8607bdec8f730e024c5e4f04341bcbb081c1910",
         x86_64_linux: "0677a18c570f837eabc1be28249f25f9ba97352598d6d50242ce9024d18dfb4f"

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
