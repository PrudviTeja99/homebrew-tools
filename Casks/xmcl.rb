cask "xmcl" do
  version "0.77.3"
  sha256 arm:          "2aa110483bf6ede0345a40724e0db28129b4f9baad1f9cf6363469918e2ea8cc",
         intel:        "f33780e8cdb5086365f443c9c760a7007d683179b5b0b44c88e58dda6a745464",
         arm64_linux:  "329c0e175549a17fc08b78e7be6484460675c44d638c0a867d02b46f497abb52",
         x86_64_linux: "2f7755bce4ccf8c191a484d0c7de8cd917a0ba2de8560ae35ca9c41a2b1d59dc"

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
