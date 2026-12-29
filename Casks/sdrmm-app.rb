cask "sdrmm-app" do
  version "2.5.6"
  sha256 arm:          "ed26c8717779047c3845f161a60d4dfc0bb30fd8d34eeaf1ae35545b20a03b44",
         intel:        "9d61918f05433cca825259e14194fb6dbad05a79c8f29d1f132fb5f0501b6f15",
         arm64_linux:  "528367220df799240f17f47079f245f49222765bfb9ae6319d4ca41d70974fc2",
         x86_64_linux: "075f4fb4afd6aa9750849878f26c230888d9ab0cf6499539ba5837d5e68bbf75"

  on_macos do
    arch arm: "aarch64", intel: "x64"

    url "https://github.com/Newspicel/sdrmm/releases/download/v#{version}/SDRmm_#{version}_#{arch}.dmg"

    depends_on macos: :monterey

    app "SDRmm.app"

    zap :not_required
  end
  on_linux do
    on_arm do
      url "https://github.com/Newspicel/sdrmm/releases/download/v#{version}/sdrmm-app_#{version}_aarch64.AppImage"
      app_image "sdrmm-app_#{version}_aarch64.AppImage", target: "sdrmm-app.AppImage"
    end
    on_intel do
      url "https://github.com/Newspicel/sdrmm/releases/download/v#{version}/sdrmm-app_#{version}_x86_64.AppImage"
      app_image "sdrmm-app_#{version}_x86_64.AppImage", target: "sdrmm-app.AppImage"
    end

    zap trash: [
      "~/.cache/sdrmm-app",
      "~/.config/sdrmm-app",
    ]
  end

  name "SDR--"
  name "sdrmm"
  desc "Modular, client-server software-defined radio"
  homepage "https://github.com/Newspicel/sdrmm"

  livecheck do
    url "https://github.com/Newspicel/sdrmm"
    strategy :github_latest
  end

  auto_updates true
end
