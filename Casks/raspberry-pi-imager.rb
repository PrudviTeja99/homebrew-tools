cask "raspberry-pi-imager" do
  version "2.0.12"
  sha256 arm:          "15b1a94c712c0032750855653c2bf129dceb401329fbce0a83d7cf05dc58a421",
         intel:        "15b1a94c712c0032750855653c2bf129dceb401329fbce0a83d7cf05dc58a421",
         arm64_linux:  "b87c82db68fbe8f4fd7c266af8a5d7b2aad3d0ddc2e4243ebd6ea77bcb65573c",
         x86_64_linux: "8a2fa9c0fe6c61f57d5826a7419131b18f33226c681c740ebc30a713928d05e3"

  on_macos do
    url "https://github.com/raspberrypi/rpi-imager/releases/download/v#{version}/rpi-imager-v#{version}.dmg"

    depends_on macos: :ventura

    app "Raspberry Pi Imager.app"

    zap trash: [
      "~/Library/Caches/Raspberry Pi",
      "~/Library/Preferences/com.raspberrypi.Raspberry Pi Imager.plist",
      "~/Library/Saved Application State/com.raspberrypi.imagingutility.savedState",
    ]
  end
  on_linux do
    on_arm do
      url "https://github.com/raspberrypi/rpi-imager/releases/download/v#{version}/Raspberry_Pi_Imager-v#{version}-cli-aarch64.AppImage"
      app_image "Raspberry_Pi_Imager-v#{version}-cli-aarch64.AppImage", target: "raspberry-pi-imager.AppImage"
    end
    on_intel do
      url "https://github.com/raspberrypi/rpi-imager/releases/download/v#{version}/Raspberry_Pi_Imager-v#{version}-cli-x86_64.AppImage"
      app_image "Raspberry_Pi_Imager-v#{version}-cli-x86_64.AppImage", target: "raspberry-pi-imager.AppImage"
    end

    zap trash: [
      "~/.cache/raspberry-pi-imager",
      "~/.config/raspberry-pi-imager",
    ]
  end

  name "Raspberry Pi Imager"
  desc "Imaging utility to install operating systems to a microSD card"
  homepage "https://www.raspberrypi.com/software/"

  livecheck do
    url "https://github.com/raspberrypi/rpi-imager"
    strategy :github_latest
  end
end
