cask "elegoo-slicer" do
  version "1.5.3.5"
  sha256 arm:          "2ff9db9d398af552738f447ad63710d61407b69a7140457238d1507c978b5d9f",
         intel:        "120467d2f61ff1ed4b085a4f062ee524041e12738a6ee32da5baf53a1a943d9c",
         x86_64_linux: "7b3b3f08e0d0d51bb472c85865d1be9b0c28385423daba1cb0c3b225d0101afc"

  on_macos do
    arch arm: "arm64", intel: "x86_64"

    url "https://github.com/ELEGOO-3D/ElegooSlicer/releases/download/v#{version}/ElegooSlicer_Mac_#{arch}_V#{version}.dmg"

    app "ElegooSlicer.app"

    zap :not_required
  end
  on_linux do
    url "https://github.com/elegooofficial/ElegooSlicer/releases/download/v#{version}/ElegooSlicer_Linux_V#{version}.AppImage"

    depends_on arch: :x86_64

    app_image "ElegooSlicer_Linux_V#{version}.AppImage", target: "elegoo-slicer.AppImage"

    zap trash: [
      "~/.cache/elegoo-slicer",
      "~/.config/elegoo-slicer",
    ]
  end

  name "ElegooSlicer"
  desc "Open-source slicer for FDM 3D printers"
  homepage "https://github.com/ELEGOO-3D/ElegooSlicer"

  livecheck do
    url "https://github.com/ELEGOO-3D/ElegooSlicer"
    strategy :github_latest
  end
end
