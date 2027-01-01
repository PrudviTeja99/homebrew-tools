cask "winc" do
  version "0.4.408"
  sha256 arm:          "eeb1573028e5b614ccd7f6af0cda6f28f2b029cf62aa1a465f3eb9f5e5c63180",
         intel:        "a108930eb1c012f81fba6d3183fc7388d966cfd12f914ebcc0dff331869e10a2",
         arm64_linux:  "361d8974ee4c4d26df299fdfbcb0f98ee0750c1109f142c50766ffe8fb8dfe00",
         x86_64_linux: "1abe348114635b7f4eb240c50d4221debb66d7466c1ccfe0fef7b4162f5a567e"

  on_macos do
    arch arm: "arm64", intel: "x64"

    url "https://github.com/DEEIX-AI/Winc/releases/download/v#{version}/Winc-#{version}-macos-#{arch}.dmg"

    app "winc.app"
    binary "#{appdir}/winc.app/Contents/MacOS/winc"

    uninstall quit: "com.deeix.winc"

    zap trash: [
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.deeix.winc.sfl*",
      "~/Library/Application Support/winc",
      "~/Library/Caches/com.deeix.winc",
      "~/Library/Caches/winc",
      "~/Library/HTTPStorages/com.deeix.winc",
      "~/Library/Preferences/com.deeix.winc.plist",
      "~/Library/Saved Application State/com.deeix.winc.savedState",
    ]
  end
  on_linux do
    on_arm do
      url "https://github.com/DEEIX-AI/Winc/releases/download/v#{version}/Winc-#{version}-linux-arm64.AppImage"
      app_image "Winc-#{version}-linux-arm64.AppImage", target: "winc.AppImage"
    end
    on_intel do
      url "https://github.com/DEEIX-AI/Winc/releases/download/v#{version}/Winc-#{version}-linux-x64.AppImage"
      app_image "Winc-#{version}-linux-x64.AppImage", target: "winc.AppImage"
    end

    zap trash: [
      "~/.cache/winc",
      "~/.config/winc",
    ]
  end

  name "Winc"
  desc "Code editor"
  homepage "https://winc.si/"

  livecheck do
    url "https://github.com/DEEIX-AI/Winc"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
    strategy :github_latest
  end

  auto_updates true
end
