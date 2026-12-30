cask "shadps4" do
  version "0.22.5"
  sha256 arm:          "cf28570ae7c22bf3eb5aedec66b515342f3bdef3b458a1240381b5d8d34ba10a",
         intel:        "cf28570ae7c22bf3eb5aedec66b515342f3bdef3b458a1240381b5d8d34ba10a",
         x86_64_linux: "8b3d3af2be5abbde0a7d4e9908cc2621864dab4045d0371dcadea950ae3a34be"

  on_macos do
    url "https://github.com/shadps4-emu/shadPS4/releases/download/v.#{version}/shadps4-macos-sdl-#{version}.zip"

    binary "shadps4"

    zap trash: "~/Library/Application Support/shadPS4"

    caveats do
      requires_rosetta
    end
  end
  on_linux do
    url "https://github.com/shadps4-emu/shadPS4/releases/download/v.#{version}/shadps4-linux-sdl-#{version}.zip"

    depends_on arch: :x86_64

    app_image "Shadps4-sdl.AppImage", target: "shadps4.AppImage"

    zap trash: [
      "~/.cache/shadps4",
      "~/.local/share/shadPS4",
    ]
  end

  name "shadPS4"
  desc "PlayStation 4 emulator"
  homepage "https://shadps4.net/"

  livecheck do
    url "https://github.com/shadps4-emu/shadPS4"
    regex(/^v?\.?(\d+(?:\.\d+)+)$/i)
    strategy :github_latest
  end
end
