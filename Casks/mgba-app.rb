cask "mgba-app" do
  version "0.10.5"
  sha256 arm:          "443b490ec728293dfcde1cb9db160f73d94c457cb1864f3ce0407e60e174b09c",
         intel:        "443b490ec728293dfcde1cb9db160f73d94c457cb1864f3ce0407e60e174b09c",
         arm64_linux:  "de3cbf437be1d5324c3853baba0dafea3311322a23829355d583308947e058e8",
         x86_64_linux: "fdf0a5c1588e1606c38315735cf48a9f9dca3573f32a3947ebc956f8297e85cd"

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
