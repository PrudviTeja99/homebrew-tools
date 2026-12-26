cask "ghost-downloader" do
  version "4.7.1"
  sha256 arm:          "3254bd26c3d4f352d73d94a8dc28624c1ad5d1b3f7951722bbfe84379a6f1f18",
         intel:        "9fc98fc71c58e5fe4c9014d168b15c59edf06ac0180cbd62dc9e5e3971eeae4c",
         arm64_linux:  "c8dad755cfa4ee48871dee59714d8451be00b7ff0ae32aafec5ab671e26ccbf6",
         x86_64_linux: "57f061df3252c125446d98cd5d139312221dd47ebea163b8f082b34b043f3d59"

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
