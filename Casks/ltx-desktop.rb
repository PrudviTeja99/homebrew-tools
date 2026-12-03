cask "ltx-desktop" do
  version "1.3.3"
  sha256 arm:          "62f1d5f21027f93aa7a5500b0fcd8b4747a00280d9dd872c666be3fce3b1f972",
         intel:        "62f1d5f21027f93aa7a5500b0fcd8b4747a00280d9dd872c666be3fce3b1f972",
         arm64_linux:  "a7f8d9fda87755cc950134714df2a6b4cb5798c1b15dce3bc220c4ac43435801",
         x86_64_linux: "57813b6e4d7332a4583fd95db2347a7abba59751a78df3811cc5408d2841243f"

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
