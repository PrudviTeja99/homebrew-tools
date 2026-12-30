cask "sdrmm-app" do
  version "2.5.7"
  sha256 arm:          "a05686e4b6e61dde42363eaeae5dedb376eb727259552e2fcc401be60a728f03",
         intel:        "c9041f12f0797c97e4a73b2e3c43450db61f6f2f337b8ae6d510084735a41491",
         arm64_linux:  "42b2a88c355d2491d3c721cf9cc8d6f95a66202e232baa971799cbbb2cc4eed0",
         x86_64_linux: "2881d12bb4bc05299d5235d84081a06cc8dd0f527d719ce9a1f84cfd22630d26"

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
