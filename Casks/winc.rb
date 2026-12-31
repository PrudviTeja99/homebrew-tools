cask "winc" do
  version "0.4.0"
  sha256 arm:          "2d034bec7fb9b2d186405eba2094951dbef5a4366c9d8721bf5aafadaa7d5885",
         intel:        "f850dc4611394b562cbfa059549c512dc2bdebbf5eea2d36b28c29dd01e35271",
         arm64_linux:  "5af3e23c426dbd44bde1bf64adc88d4b060e55a289156b5795537cd3e38d0efe",
         x86_64_linux: "d76c073bae63500d02591909922ad317af192b9cd389cf60147e9b348705ab7b"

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
