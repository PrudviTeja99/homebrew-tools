cask "retroarch" do
  version "1.22.2"
  sha256 :no_check # required as upstream package is often updated in place

  on_macos do
    url "https://buildbot.libretro.com/stable/#{version}/apple/osx/x86_64/RetroArch.dmg"

    conflicts_with cask: "retroarch-metal"

    app "RetroArch.app"

    zap trash: [
      "~/Documents/RetroArch",
      "~/Library/Application Support/RetroArch",
      "~/Library/Saved Application State/com.libretro.RetroArch.savedState",
    ]

    caveats do
      requires_rosetta
    end
  end
  on_linux do
    url "https://buildbot.libretro.com/stable/#{version}/linux/x86_64/RetroArch.7z"

    depends_on arch: :x86_64

    app_image "RetroArch-Linux-x86_64/RetroArch-Linux-x86_64.AppImage", target: "retroarch.AppImage"

    zap trash: "~/.config/retroarch"
  end

  name "RetroArch"
  desc "Frontend for emulators, game engines and media players (OpenGL graphics API)"
  homepage "https://www.retroarch.com/"

  livecheck do
    url "https://buildbot.libretro.com/stable/"
    regex(%r{href=["']?/stable/v?(\d+(?:\.\d+)+)/?["' >]}i)
  end
end
