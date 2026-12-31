cask "sdrmm-app" do
  version "2.5.8"
  sha256 arm:          "2219c35a5e707edaa6a91858dd7b043307c58608e23949832e719a2d5ae9f5c3",
         intel:        "63e035ac108d39bc703e3687da71ca53a41cd2bae64962e38a97a185e4d59757",
         arm64_linux:  "43843be94f07879a61bcc681a72d86b653df29bcc4f0b36b768b59fad499b0d2",
         x86_64_linux: "a3c4977ceac302a7c4d6d9c5d902ba6a0ef291f3de193a9d78024745c02747b9"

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
