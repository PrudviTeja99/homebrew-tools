cask "winc" do
  version "0.3.798"
  sha256 arm:          "be583a1e6e9d446d0fcfea91668197f43f55e24690306c452a1a3bf0ddfe6e09",
         intel:        "7d550b5eb45fc83f21c521bb1cf86215b520529d9bca5b36438835d23db637f9",
         arm64_linux:  "31d612921a189e0556bfc53c56182a049db920b4282abb429199061347d81f7e",
         x86_64_linux: "8cbf46bf96661ffbc5896fe61aa5f5222d7b59c9944d900b58241e9f4d2dba1b"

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

    livecheck do
      url "https://github.com/DEEIX-AI/Winc"
      strategy :github_latest
    end

    zap trash: [
      "~/.cache/winc",
      "~/.config/winc",
    ]
  end

  name "Winc"
  desc "Code editor"
  homepage "https://winc.si/"

  auto_updates true
end
