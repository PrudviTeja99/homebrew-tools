cask "ghost-downloader" do
  version "4.6.6"
  sha256 arm:          "3450b5aa2397ea3c16fe9595b1577b921997051ca6c9beeeb06df4f7a3ba930d",
         intel:        "c8fbf859ad434f01d5b6b28367de6f2cff4e4fd4f394241b71ac6da7a72d3779",
         arm64_linux:  "7959d8a66fb427df2a63407c534d15b3b060c3e4824e245f81f7d85246acb754",
         x86_64_linux: "513824ccc2a6528da35ee4a668cd441cd5ae47e415c04b8c3d0492db5fdf8d4e"

  on_macos do
    arch arm: "arm64", intel: "x86_64"

    url "https://github.com/XiaoYouChR/Ghost-Downloader-3/releases/download/v#{version}/Ghost-Downloader-v#{version}-macOS-#{arch}.dmg"

    depends_on macos: :ventura

    app "Ghost Downloader.app"

    uninstall quit: [
      "com.xychr.ghostdownloader",
      "io.github.xiaoyouchr.GhostDownloader",
    ]

    zap trash: [
      "~/Library/Application Support/GhostDownloader",
      "~/Library/Preferences/io.github.xiaoyouchr.GhostDownloader.plist",
    ]
  end
  on_linux do
    on_arm do
      url "https://github.com/XiaoYouChR/Ghost-Downloader-3/releases/download/v#{version}/Ghost-Downloader-v#{version}-Linux-arm64.AppImage"
      app_image "Ghost-Downloader-v#{version}-Linux-arm64.AppImage", target: "ghost-downloader.AppImage"
    end
    on_intel do
      url "https://github.com/XiaoYouChR/Ghost-Downloader-3/releases/download/v#{version}/Ghost-Downloader-v#{version}-Linux-x86_64.AppImage"
      app_image "Ghost-Downloader-v#{version}-Linux-x86_64.AppImage", target: "ghost-downloader.AppImage"
    end

    zap trash: [
      "~/.cache/ghost-downloader",
      "~/.config/ghost-downloader",
    ]
  end

  name "Ghost Downloader"
  desc "Cross-platform multithreaded download manager"
  homepage "https://gd.xychr.com/"

  livecheck do
    url "https://github.com/XiaoYouChR/Ghost-Downloader-3"
    strategy :github_latest
  end
end
