cask "melonds" do
  version "1.1"
  sha256 arm:          "79843a5e5cab93188bd11942bff5440b9505ee91c6f526f7e90c22e3cff6718d",
         intel:        "79843a5e5cab93188bd11942bff5440b9505ee91c6f526f7e90c22e3cff6718d",
         arm64_linux:  "c537ae018d6dcedfe9da0317a1d5c0163e69201e23abfa163fa2a63e437ace09",
         x86_64_linux: "bf377420a2e95f2cd2cdda17d5372b51c2534f858b038db9ec6d129554875124"

  on_macos do
    url "https://github.com/melonDS-emu/melonDS/releases/download/#{version}/melonDS-#{version}-macOS-universal.zip"

    app "melonDS.app"

    zap trash: "~/Library/Preferences/melonDS/melonDS.ini"
  end
  on_linux do
    arch arm: "aarch64", intel: "x86_64"

    url "https://github.com/melonDS-emu/melonDS/releases/download/#{version}/melonDS-#{version}-appimage-#{arch}.zip"

    app_image "melonDS-#{arch}.AppImage", target: "melonds.AppImage"

    zap trash: [
      "~/.config/melonDS",
      "~/.local/share/melonDS",
    ]
  end

  name "melonDS"
  desc "Nintendo DS and DSi emulator"
  homepage "https://melonds.kuribo64.net/"

  livecheck do
    url "https://github.com/melonDS-emu/melonDS"
    strategy :github_latest
  end
end
