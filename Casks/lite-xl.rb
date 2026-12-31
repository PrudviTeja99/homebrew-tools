cask "lite-xl" do
  version "2.1.9"
  sha256 arm:          "0e8f58a005b0ef82c6e853261cd96f0a1bdf30a923aec87b0314caf17f67f9d0",
         intel:        "7498683722a08f31a7d33e0af95233663e9347194a090fdb02e2ea13efb557da",
         x86_64_linux: "3fea3ea04747c46ac07a1da05b97dbd94cb2ff7febe288be250e949661db52ae"

  on_macos do
    arch arm: "arm64", intel: "x86_64"

    url "https://github.com/lite-xl/lite-xl/releases/download/v#{version}/lite-xl-v#{version}-addons-macos-#{arch}.dmg"

    app "Lite XL.app"

    zap trash: "~/.config/lite-xl"
  end
  on_linux do
    url "https://github.com/lite-xl/lite-xl/releases/download/v#{version}/LiteXL-v#{version}-addons-x86_64.AppImage"

    depends_on arch: :x86_64

    app_image "LiteXL-v#{version}-addons-x86_64.AppImage", target: "lite-xl.AppImage"

    zap trash: "~/.config/lite-xl"
  end

  name "Lite XL"
  desc "Lightweight, practical, and extensible text editor"
  homepage "https://lite-xl.com/"

  livecheck do
    url "https://github.com/lite-xl/lite-xl"
    strategy :github_latest
  end
end
