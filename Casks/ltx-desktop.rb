cask "ltx-desktop" do
  version "1.3.4"
  sha256 arm:          "bbe7ae91c6f9fd7ef42429f92f65052b1f369126cb00e8034f499f1963154cf0",
         intel:        "bbe7ae91c6f9fd7ef42429f92f65052b1f369126cb00e8034f499f1963154cf0",
         arm64_linux:  "9eb57c8db3f6479259f87d9984f1446ca0808ca4458bd8c17f45d00714c869b0",
         x86_64_linux: "c467a4ab8718d19a4a014c9a217940f11873e7b6ae25a9e4d3e4e948925c4434"

  on_macos do
    url "https://github.com/Lightricks/LTX-Desktop/releases/download/v#{version}/LTX-Desktop-arm64.dmg"

    depends_on arch: :arm64
    depends_on macos: :sonoma

    app "LTX Desktop.app"

    zap :not_required
  end
  on_linux do
    on_arm do
      url "https://github.com/Lightricks/LTX-Desktop/releases/download/v#{version}/LTX-Desktop-arm64.AppImage"
      app_image "LTX-Desktop-arm64.AppImage", target: "ltx-desktop.AppImage"
    end
    on_intel do
      url "https://github.com/Lightricks/LTX-Desktop/releases/download/v#{version}/LTX-Desktop-x86_64.AppImage"
      app_image "LTX-Desktop-x86_64.AppImage", target: "ltx-desktop.AppImage"
    end

    zap trash: [
      "~/.cache/ltx-desktop",
      "~/.config/ltx-desktop",
    ]
  end

  name "LTX Desktop"
  desc "Desktop app for generating videos with LTX models"
  homepage "https://ltx.io/ltx-desktop"

  livecheck do
    url "https://github.com/Lightricks/LTX-Desktop"
    strategy :github_latest
  end

  auto_updates true
end
