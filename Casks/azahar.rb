cask "azahar" do
  version "2127.1.1"
  sha256 arm:          "d5f8642611be4c6cdff71b77f865ed2bbfca0fff4334df710db90e613edeb67c",
         intel:        "046ebb3c601f41c480b054c3810768e515f11c6dd3af9d2d968fc3a18a289017",
         x86_64_linux: "0338235f2391744ec4ce11b624e5d4b1ff59b344175f91d5e7d7c2c65fd59641"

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
