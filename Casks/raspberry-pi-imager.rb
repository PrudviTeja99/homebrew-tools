cask "raspberry-pi-imager" do
  version "2.1.0"
  sha256 arm:          "3632c03a55bf31a3d061ce344a70f4bdd5a86104e01605fae4ec2e6a8001a8b8",
         intel:        "3632c03a55bf31a3d061ce344a70f4bdd5a86104e01605fae4ec2e6a8001a8b8",
         arm64_linux:  "1eaddc3e340dfdca145df2005035be552bb6f72bf9bd44dd73d93ddd2b116337",
         x86_64_linux: "c7433d8bddbe91fa0a87dd22a89a1fda8bc70cbc63735eaa87239a78d9acbad2"

  on_macos do
    url "https://github.com/raspberrypi/rpi-imager/releases/download/v#{version}/imager_#{version}.dmg"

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
      url "https://github.com/raspberrypi/rpi-imager/releases/download/v#{version}/imager-cli_#{version}_arm64.AppImage"
      app_image "imager-cli_#{version}_arm64.AppImage", target: "raspberry-pi-imager.AppImage"
    end
    on_intel do
      url "https://github.com/raspberrypi/rpi-imager/releases/download/v#{version}/imager-cli_#{version}_amd64.AppImage"
      app_image "imager-cli_#{version}_amd64.AppImage", target: "raspberry-pi-imager.AppImage"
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
