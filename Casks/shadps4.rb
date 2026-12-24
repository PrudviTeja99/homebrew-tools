cask "shadps4" do
  version "0.22.0"
  sha256 arm:          "7d4eeb8182b3177ce888363edce0424beee1353a083efedde0074aea77ba199b",
         intel:        "7d4eeb8182b3177ce888363edce0424beee1353a083efedde0074aea77ba199b",
         x86_64_linux: "728a44c433dce59dceff0c24e66fe6e786e2edf3e4243084afd40253ca666a66"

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
