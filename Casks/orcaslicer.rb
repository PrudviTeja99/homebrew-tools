cask "orcaslicer" do
  version "2.5.5"
  sha256 arm:          "ff1657329ed3492f3e4f55812a50257c74f2988c6fdfcecebb7f4fd07b2ae24c",
         intel:        "ff1657329ed3492f3e4f55812a50257c74f2988c6fdfcecebb7f4fd07b2ae24c",
         arm64_linux:  "7ab490c9a528a418dfbc894c34e933bf6d0678f3277bfc2f313d81507b1c1367",
         x86_64_linux: "9b54233d2d9bea7f670a5a80db4b4c27c8368e9f07950832caf476ea811586d6"

  on_macos do
    url "https://github.com/OrcaSlicer/OrcaSlicer/releases/download/v#{version}/OrcaSlicer_Mac_universal_V#{version}.dmg"

    app "OrcaSlicer.app"

    zap trash: [
      "~/Library/Application Support/OrcaSlicer",
      "~/Library/Caches/com.softfever3d.orca-slicer",
      "~/Library/HTTPStorages/com.softfever3d.orcaslicer.binarycookies",
      "~/Library/Preferences/com.orcaslicer.OrcaSlicer.plist",
      "~/Library/Preferences/com.softfever3d.orca-slicer.plist",
      "~/Library/Saved Application State/com.softfever3d.orca-slicer.savedState",
      "~/Library/WebKit/com.softfever3d.orca-slicer",
    ]
  end
  on_linux do
    on_arm do
      url "https://github.com/OrcaSlicer/OrcaSlicer/releases/download/v#{version}/OrcaSlicer_Linux_AppImage_Ubuntu2404_aarch64_V#{version}.AppImage"
      app_image "OrcaSlicer_Linux_AppImage_Ubuntu2404_aarch64_V#{version}.AppImage", target: "orcaslicer.AppImage"
    end
    on_intel do
      url "https://github.com/OrcaSlicer/OrcaSlicer/releases/download/v#{version}/OrcaSlicer_Linux_AppImage_Ubuntu2404_V#{version}.AppImage"
      app_image "OrcaSlicer_Linux_AppImage_Ubuntu2404_V#{version}.AppImage", target: "orcaslicer.AppImage"
    end

    livecheck do
      url "https://github.com/OrcaSlicer/OrcaSlicer"
      strategy :github_latest
    end

    zap trash: [
      "~/.cache/orcaslicer",
      "~/.config/orcaslicer",
    ]
  end

  name "Orca Slicer"
  desc "G-code generator for 3D printers"
  homepage "https://github.com/OrcaSlicer/OrcaSlicer"

  conflicts_with cask: "orcaslicer@nightly"
end
