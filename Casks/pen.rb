cask "pen" do
  version "2.0.5"
  sha256 arm:          "5b1a833b2dd3f90895f33a95a95db431252c3aaf9035ef073cc6b31614ebc090",
         intel:        "e1f54aef0b64d86ac6313860cd80b94d62f12e46da0fb683a265e1242190c2b6",
         arm64_linux:  "ba7296e19870612df6a8eb08d156417ed2ad3c694f1361fdcbed83b85c114d13",
         x86_64_linux: "34777a70e400affb4e5780b02322c53379402362e0958b15a3315a2d850364f5"

  on_macos do
    arch arm: "arm64", intel: "x64"

    url "https://github.com/highagency/pen-desktop-releases/releases/download/v#{version}/Pen-#{version}-mac-#{arch}.dmg"

    depends_on macos: :ventura

    app "Pen.app"

    zap trash: [
      "~/.pencil",
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/dev.pencil.desktop.sfl*",
      "~/Library/Application Support/Pen",
      "~/Library/Caches/pen-updater",
      "~/Library/Logs/Pen",
      "~/Library/Preferences/dev.pencil.desktop.plist",
    ]
  end
  on_linux do
    on_arm do
      url "https://github.com/highagency/pen-desktop-releases/releases/download/v#{version}/Pen-#{version}-linux-arm64.AppImage"
      app_image "Pen-#{version}-linux-arm64.AppImage", target: "pen.AppImage"
    end
    on_intel do
      url "https://github.com/highagency/pen-desktop-releases/releases/download/v#{version}/Pen-#{version}-linux-x86_64.AppImage"
      app_image "Pen-#{version}-linux-x86_64.AppImage", target: "pen.AppImage"
    end

    livecheck do
      url "https://github.com/highagency/pen-desktop-releases"
      strategy :github_latest
    end

    zap trash: [
      "~/.cache/pen",
      "~/.config/pen",
    ]
  end

  name "Pen"
  desc "Agentic design canvas"
  homepage "https://pen.dev/"

  auto_updates true
end
