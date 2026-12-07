cask "shadps4" do
  version "0.21.0"
  sha256 arm:          "391b585d3131ebf69c585410349117d9436e529151e430156c02f7ffde364b8f",
         intel:        "391b585d3131ebf69c585410349117d9436e529151e430156c02f7ffde364b8f",
         x86_64_linux: "7c41c58254461d742b5edf564e23795697b63e9e46de11d0e1ed67bd2cbaae68"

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
