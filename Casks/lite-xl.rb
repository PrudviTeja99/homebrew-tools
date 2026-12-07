cask "lite-xl" do
  version "2.1.8"
  sha256 arm:          "141b6fe53ffce081e38a9759702a5e7ae4269d199fb5466761314e0f502ff03a",
         intel:        "e6eb763cd2ac31e42c7488b93b4c8946bc4904e8799fc46aede23afedd88fb9d",
         x86_64_linux: "3f44bdd1270a9ffc8cb4ae572a1e54952e34e8ea0e7afb07c27d07e506adb295"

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
