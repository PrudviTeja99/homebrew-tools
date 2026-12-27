cask "ghost-downloader" do
  version "4.7.3"
  sha256 arm:          "a84e14eddbb9068e8f8ccff973baaf03abb87a2f2c88250512abff23b566c238",
         intel:        "8afbe8e0c2a18a3e37b8be75f31b09b07ad0659c0456d06cd1047763a0c723ad",
         arm64_linux:  "e8bdcc3297bbaf99e40e3731cf5802741af9fbc2e7bb4ecc5bf14924a33b9920",
         x86_64_linux: "09c0c610d8b5bd81d59b81710a9224cd628e9cc3237eadf89bd4a6e9c5d3ba2d"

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
