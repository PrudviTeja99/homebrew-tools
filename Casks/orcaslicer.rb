cask "orcaslicer" do
  version "2.5.4"
  sha256 arm:          "f66f3cc9879bdbc829a813a7e7890c62b163a28606b17742aa93426630cc7c64",
         intel:        "f66f3cc9879bdbc829a813a7e7890c62b163a28606b17742aa93426630cc7c64",
         arm64_linux:  "e776090e702561546c2efb37f87de89622e966005c461285238417a09b072ec1",
         x86_64_linux: "aea86c5739040cec064a9e39b60ed3ac2eaa9e8955d2f5a72a2dc021cb91f594"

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
