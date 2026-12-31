cask "xmcl" do
  version "0.75.0"
  sha256 arm:          "2475d39d4f686f5995512d3c12ed377ddc16f021a4f0067b34f35a2905837a3d",
         intel:        "04da15888f529d6c27b5c7a6bbdc28e7ccdde893144b2cd870422287ad0c3a69",
         arm64_linux:  "c4770610af5253284496943915f95ce03842629006944a953ff9a10c5fcbaca8",
         x86_64_linux: "d8c18ac6112ab3df8f271a21b4dfbcf0db36a5501fe38460257e902579db6e38"

  on_macos do
    arch arm: "arm64", intel: "x64"

    url "https://github.com/Voxelum/x-minecraft-launcher/releases/download/v#{version}/xmcl-#{version}-#{arch}.dmg"

    depends_on macos: :monterey

    app "XMCL.app"

    uninstall quit: "xmcl"

    zap trash: [
      "~/Library/Application Support/xmcl",
      "~/Library/Preferences/xmcl.plist",
    ]
  end
  on_linux do
    arch arm: "arm64", intel: "x86_64"

    url "https://github.com/Voxelum/x-minecraft-launcher/releases/download/v#{version}/xmcl-#{version}-#{arch}.AppImage"

    app_image "xmcl-#{version}-#{arch}.AppImage", target: "xmcl.AppImage"

    zap trash: [
      "~/.config/xmcl",
      "~/.local/share/xmcl",
    ]
  end

  name "X Minecraft Launcher"
  desc "Open-source Minecraft launcher with modern UX"
  homepage "https://xmcl.app/"

  livecheck do
    url "https://github.com/Voxelum/x-minecraft-launcher"
    strategy :github_latest
  end
end
