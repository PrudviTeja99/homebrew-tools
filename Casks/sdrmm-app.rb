cask "sdrmm-app" do
  version "2.5.2"
  sha256 arm:          "9115f78e92e1b75d22f3400588bc3960fad59e3c2fcb3c6b3895bbcc511cce38",
         intel:        "183a6755254f2712f5ee3630b992d64392ae40aee62b0e56bbb16caea4f8cdcc",
         arm64_linux:  "d6bc474beb81b692b88d9406c8d027de1b04072194d1c8382db78bb7047f9930",
         x86_64_linux: "52e4ff92532107e53c2929d5c20bf35e2ed9b10265b4d6637ab53dbf0ba29d71"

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
