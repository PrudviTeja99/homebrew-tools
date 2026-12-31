cask "azahar" do
  version "2127.1"
  sha256 arm:          "b4aa67f86ac69985d56f6e7e7d3b7e0c9e1e79411c761ace7f313a26aa839848",
         intel:        "db6e35f104baac97037010abd31ca3671b6d54601502c0bc83724de7b8b64255",
         x86_64_linux: "da8c528b4af8a992a32e9dc1f388ba9a796b2d7fc481c53bd39533e049e099d1"

  on_macos do
    arch arm: "arm64", intel: "x86_64"

    url "https://github.com/azahar-emu/azahar/releases/download/#{version}/azahar-macos-#{arch}-#{version}.zip"

    depends_on macos: :ventura

    app "azahar-macos-#{arch}-#{version}/Azahar.app"

    zap trash: [
      "~/Library/Application Support/Azahar",
      "~/Library/Preferences/org.azahar-emu.azahar.plist",
    ]
  end
  on_linux do
    url "https://github.com/azahar-emu/azahar/releases/download/#{version}/azahar.AppImage"

    depends_on arch: :x86_64

    app_image "azahar.AppImage", target: "azahar.AppImage"

    zap trash: [
      "~/.cache/azahar-emu",
      "~/.config/azahar-emu",
      "~/.local/share/azahar-emu",
    ]
  end

  name "Azahar"
  desc "Nintendo 3DS emulator"
  homepage "https://azahar-emu.org/"

  livecheck do
    url "https://github.com/azahar-emu/azahar"
    strategy :github_latest
  end
end
