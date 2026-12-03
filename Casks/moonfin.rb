cask "moonfin" do
  version "3.1.1"
  sha256 arm:          "15eeb4f1c282795999d8c2ba8ebc307f18a501382323f9408c00b01eb166da59",
         intel:        "15eeb4f1c282795999d8c2ba8ebc307f18a501382323f9408c00b01eb166da59",
         arm64_linux:  "6074141354154213d454561f74134cfaa85400935218fa0ce697c0c3a7af0a46",
         x86_64_linux: "07ccabd1e0e626e8b3ce32aeab067dd9c1346855b0401e07ca732cea9334f2d7"

  on_macos do
    url "https://github.com/Moonfin-Client/Moonfin-Core/releases/download/#{version}/Moonfin_macOS_v#{version}.dmg"

    depends_on macos: :sequoia

    app "Moonfin.app"

    zap :not_required
  end
  on_linux do
    on_arm do
      url "https://github.com/Moonfin-Client/Moonfin-Core/releases/download/#{version}/Moonfin_LinuxARM64_v#{version}.AppImage"
      app_image "Moonfin_LinuxARM64_v#{version}.AppImage", target: "moonfin.AppImage"
    end
    on_intel do
      url "https://github.com/Moonfin-Client/Moonfin-Core/releases/download/#{version}/Moonfin_Linux_v#{version}.AppImage"
      app_image "Moonfin_Linux_v#{version}.AppImage", target: "moonfin.AppImage"
    end

    zap trash: [
      "~/.cache/moonfin",
      "~/.config/moonfin",
    ]
  end

  name "Moonfin"
  desc "Media streaming client for Jellyfin and Emby"
  homepage "https://moonfin.io/"

  livecheck do
    url "https://github.com/Moonfin-Client/Moonfin-Core"
    strategy :github_latest
  end
end
