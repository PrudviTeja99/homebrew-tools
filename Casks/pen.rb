cask "pen" do
  version "2.0.6"
  sha256 arm:          "29973fe26af2c28088cada9320420f973b8ba71df178a548d25cf97c8cb387f6",
         intel:        "53ff836f9a70ee6aaffd8ce11d76089a68f7bf41f981b74fbcc759d532848145",
         arm64_linux:  "5252ae92e2d740034d933ed976903da7cb873290bdcd43b9e93dd31b88c1d86e",
         x86_64_linux: "0b16b57d7fd19f789ff20c0ba3c5fe6d21e4971939877a56874ce39d12da7fe3"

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
