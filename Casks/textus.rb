cask "textus" do
  version "1.4.10"
  sha256 arm:          "d517d7f2e58095569968a69dd18c18f5dcecccc6f0353617dfdeedfd5153dc95",
         intel:        "be40389157cd39f11899331ac8ba8819c32e3e677d40026966573d6e22a4e50d",
         arm64_linux:  "c0284dc6a7ee4f4f813ed236752e7d42a8d24f05cd9ce6ff2eeb4a22ce484cce",
         x86_64_linux: "7e86ace4427364739859c15a6319f8e8f5586defc2df3dc41db752cf28a35c05"

  on_macos do
    arch arm: "aarch64", intel: "x64"

    url "https://github.com/CatVinci-Studio/Textus/releases/download/v#{version}/Textus_#{version}_#{arch}.dmg"

    app "Textus.app"

    zap :not_required
  end
  on_linux do
    on_arm do
      url "https://github.com/CatVinci-Studio/Textus/releases/download/v#{version}/Textus_#{version}_aarch64.AppImage"
      app_image "Textus_#{version}_aarch64.AppImage", target: "textus.AppImage"
    end
    on_intel do
      url "https://github.com/CatVinci-Studio/Textus/releases/download/v#{version}/Textus_#{version}_amd64.AppImage"
      app_image "Textus_#{version}_amd64.AppImage", target: "textus.AppImage"
    end

    zap trash: [
      "~/.cache/textus",
      "~/.config/textus",
    ]
  end

  name "Textus"
  desc "Writing environment for Markdown with AI writing tools"
  homepage "https://textus.md/"

  livecheck do
    url "https://github.com/CatVinci-Studio/Textus"
    strategy :github_latest
  end

  auto_updates true
end
