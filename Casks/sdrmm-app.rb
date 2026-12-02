cask "sdrmm-app" do
  version "2.5.1"
  sha256 arm:          "2662a95290e34c7090c3a09aa9bbd152c16c4752275d75a532ff5083a480e96e",
         intel:        "a642485a5786772666c5756f8326fa2e0518dbceae79dde685c5c2e43b97cc05",
         arm64_linux:  "c27c39e4339cff4015187ebef96e58c68f44fa6af3e8269ceb37f0c354441bd7",
         x86_64_linux: "687c12e8500dc7b3ab933e2dfffb29a679e35652e7df9203c1001e9dedeb3d66"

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
      app_image "sdrmm-app_2.5.2_aarch64.AppImage", target: "sdrmm-app.AppImage"
    end
    on_intel do
      url "https://github.com/Newspicel/sdrmm/releases/download/v#{version}/sdrmm-app_#{version}_x86_64.AppImage"
      app_image "sdrmm-app_2.5.2_x86_64.AppImage", target: "sdrmm-app.AppImage"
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
