cask "orcaslicer" do
  version "2.5.3"
  sha256 arm:          "7bc16298bf452f6c497e639c7e87d7f91725c0758ba97828fb48282a129af7bc",
         intel:        "7bc16298bf452f6c497e639c7e87d7f91725c0758ba97828fb48282a129af7bc",
         arm64_linux:  "c81ccb6553e92d138d3a67e887029cf82f7f68c44df7a6c9fea9eb0675f53810",
         x86_64_linux: "9f267beb0d6264d0326c888616d2a5a81461acb847de1c44a5a3178b3049b89a"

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
