cask "moonfin" do
  version "3.2.0"
  sha256 arm:          "55ade681683d026ff4801d80b9146efde77a940dfa1f43875276186203b0413e",
         intel:        "55ade681683d026ff4801d80b9146efde77a940dfa1f43875276186203b0413e",
         arm64_linux:  "799fe5007406f0f3a7724d9210ba1dd3a2d91973eae32006f8a6a2a4cdbf9cfe",
         x86_64_linux: "d496c6fd7bb846325337dd1d39d83773686964341779d5ed7cd8219d08fe7cc9"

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
