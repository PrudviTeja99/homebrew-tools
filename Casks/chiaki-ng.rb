cask "chiaki-ng" do
  version "1.10.1"
  sha256 arm:          "cf34b0bd808177beadf42563bdca166818193f847fa6b8956bcdaafae31f7e06",
         arm64_linux:  "e5d50f615f286e5ef8d6351ecc3710712a80d84bde6b7aacbe9941b87e5d9674",
         x86_64_linux: "060a39ad0a3ab6948e7ed280e07532ecfc63a9c5fb806cdeaf2a9bf6c73741d6"

  on_macos do
    url "https://github.com/streetpea/chiaki-ng/releases/download/v#{version}/chiaki-ng-macos_arm64-Release.dmg"

    depends_on arch: :arm64

    app "chiaki-ng.app"

    zap trash: [
      "~/Library/Application Support/chiaki-ng",
      "~/Library/Preferences/com.chiaki.chiaki-ng.plist",
    ]
  end
  on_linux do
    arch arm: "arm64", intel: "x86_64"

    url "https://github.com/streetpea/chiaki-ng/releases/download/v#{version}/chiaki-ng.AppImage_#{arch}"

    app_image "chiaki-ng.AppImage_#{arch}", target: "chiaki-ng.AppImage"

    zap trash: [
      "~/.cache/chiaki-ng",
      "~/.config/Chiaki",
      "~/.local/share/Chiaki",
    ]
  end

  name "chiaki-ng"
  desc "PlayStation Remote Play client"
  homepage "https://streetpea.github.io/chiaki-ng/"

  livecheck do
    url "https://github.com/streetpea/chiaki-ng"
    strategy :github_latest
  end
end
