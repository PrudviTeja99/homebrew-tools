cask "flycast" do
  version "2.7"
  sha256 arm:          "dbd59cb88f52a95ea4de90693bb4ac156530452d5457f2cc4f656fdfd242fc26",
         intel:        "dbd59cb88f52a95ea4de90693bb4ac156530452d5457f2cc4f656fdfd242fc26",
         x86_64_linux: "5b9f8a636a6acb8446bc78fe96650d8cb8233ac9f8ce69665dab3f39a1cbaae1"

  on_macos do
    url "https://github.com/flyinghead/flycast/releases/download/v#{version}/flycast-macOS-#{version}.zip"

    app "Flycast.app"

    zap rmdir: [
      "/Library/Application Support/Flycast",
      "~/.flycast",
      "~/.reicast",
    ]
  end
  on_linux do
    url "https://github.com/flyinghead/flycast/releases/download/v#{version}/flycast-x86_64-#{version}.AppImage"

    depends_on arch: :x86_64

    app_image "flycast-x86_64-#{version}.AppImage", target: "flycast.AppImage"

    zap trash: [
      "~/.config/flycast",
      "~/.local/share/flycast",
    ]
  end

  name "Flycast"
  desc "Dreamcast, Naomi and Atomiswave emulator"
  homepage "https://github.com/flyinghead/flycast"

  livecheck do
    url "https://github.com/flyinghead/flycast"
    strategy :github_latest
  end
end
