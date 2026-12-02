cask "landrop" do
  version "0.4.0"
  sha256 arm:          "069f7ce4d43647a8e968de77ae1dd277e984d6ded6bf7cdac5caf979a7ac7123",
         intel:        "069f7ce4d43647a8e968de77ae1dd277e984d6ded6bf7cdac5caf979a7ac7123",
         x86_64_linux: "e33b278a7bb3143677da688096e7d370249aff3c2a29491a8bf2dc4f56586f7f"

  on_macos do
    url "https://github.com/LANDrop/LANDrop/releases/download/v#{version}/LANDrop-#{version}-macos.dmg"

    app "LANDrop.app"

    zap :not_required
  end
  on_linux do
    url "https://github.com/LANDrop/LANDrop/releases/download/v#{version}/LANDrop-#{version}-linux.AppImage"

    depends_on arch: :x86_64

    app_image "LANDrop-#{version}-linux.AppImage", target: "landrop.AppImage"

    zap trash: [
      "~/.cache/landrop",
      "~/.config/landrop",
    ]
  end

  name "LANDrop"
  desc "Drop any files to any devices on your LAN"
  homepage "https://landrop.app/"

  livecheck do
    url "https://github.com/LANDrop/LANDrop"
    strategy :github_latest
  end
end
