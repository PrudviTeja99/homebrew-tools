cask "ghost-downloader" do
  version "4.7.0"
  sha256 arm:          "f0778ae7e9e3d5d4b96e71a798e41436b1d9c2b3450d284dadcfdf55eb4254d3",
         intel:        "dead3962341c877b7a28669c0cbfddd18a1754af664688c05b90565c8ce45694",
         arm64_linux:  "32917c6d3d04ac750b5e8057ee66abd0b8d65df622cb7374740a1ecf637e262d",
         x86_64_linux: "b86b557ff26cabc135a402d9e0e9769c5b1c2e9387ef55df14c6600100f08b27"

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
