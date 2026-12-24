cask "ltx-desktop" do
  version "1.3.5"
  sha256 arm:          "c840685fb20d1ec19e30c3d29c14543a3706a5bcf00a8bab3ffa0e8f7e9b316b",
         intel:        "c840685fb20d1ec19e30c3d29c14543a3706a5bcf00a8bab3ffa0e8f7e9b316b",
         arm64_linux:  "f69163d2fd2b8b6872515573ee508e165a06c0d6a88c9233010bdb2f777b0200",
         x86_64_linux: "fa593368d2f5b2f1c107d4da48cf267ec9665c1cfebc0b528b8fcfc88220d1b4"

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
