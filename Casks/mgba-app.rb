cask "mgba-app" do
  version "0.11.0"
  sha256 arm:          "0b4a94c2db46e8e2471901cde1986e684f5ed5bfcc89531d6f609f749d2208b0",
         intel:        "0b4a94c2db46e8e2471901cde1986e684f5ed5bfcc89531d6f609f749d2208b0",
         arm64_linux:  "09c921b2ff014aba874b7c029d933306f2d126c6ab2830a6d17c92a25c2e5686",
         x86_64_linux: "add8e82fadc264245ac2d20c957f4cc779cf60e0603df1bfe2edb051f85b430a"

  on_macos do
    url "https://github.com/mgba-emu/mgba/releases/download/#{version}/mGBA-#{version}-macos.dmg"

    app "mGBA.app"

    zap trash: [
      "~/Library/Preferences/com.endrift.mgba-qt.plist",
      "~/Library/Saved Application State/com.endrift.mgba-qt.savedState",
    ]
  end
  on_linux do
    arch arm: "arm64", intel: "x64"

    url "https://github.com/mgba-emu/mgba/releases/download/#{version}/mGBA-#{version}-appimage-#{arch}.appimage"

    app_image "mGBA-#{version}-appimage-#{arch}.appimage", target: "mgba.AppImage"

    zap trash: "~/.config/mgba"
  end

  name "mGBA"
  desc "Game Boy Advance emulator"
  homepage "https://mgba.io/"

  livecheck do
    url "https://github.com/mgba-emu/mgba"
    strategy :github_latest
  end
end
