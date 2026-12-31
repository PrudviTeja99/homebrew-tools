cask "siyuan" do
  version "3.9.1"
  sha256 arm:          "6945c3aa89147ba2cc01785dede496058b1e134617bfd2d849e6dadd9be154f1",
         intel:        "4759a984cf135e88fb95c9e25397cfee1c567615b4d773dac9049d1bd6a9f647",
         arm64_linux:  "43fe6138eaeb76669f05ada4001b22f0218a72db5493533f2e898a1320554d95",
         x86_64_linux: "e5b6a0cbdbc4330f094a38d93eeb565d29dd5ff196ac7adeaa557c8992dd2ae6"

  on_macos do
    arch arm: "-arm64"

    url "https://github.com/siyuan-note/siyuan/releases/download/v#{version}/siyuan-#{version}-mac#{arch}.dmg"

    depends_on macos: :ventura

    app "SiYuan.app"
    binary "#{appdir}/SiYuan.app/Contents/Resources/kernel/SiYuan-Kernel", target: "siyuan"

    zap trash: [
      "~/.siyuan",
      "~/Library/Application Scripts/FJT3K7XAD8.org.b3log.siyuan.quicklook",
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/org.b3log.siyuan.sfl*",
      "~/Library/Application Support/SiYuan",
      "~/Library/Application Support/SiYuan-Electron",
      "~/Library/Group Containers/FJT3K7XAD8.org.b3log.siyuan.quicklook",
      "~/Library/Preferences/org.b3log.siyuan.plist",
      "~/Library/Saved Application State/org.b3log.siyuan.savedState",
    ]
  end
  on_linux do
    on_arm do
      url "https://github.com/siyuan-note/siyuan/releases/download/v#{version}/siyuan-#{version}-linux-arm64.AppImage"
      app_image "siyuan-#{version}-linux-arm64.AppImage", target: "siyuan.AppImage"
    end
    on_intel do
      url "https://github.com/siyuan-note/siyuan/releases/download/v#{version}/siyuan-#{version}-linux.AppImage"
      app_image "siyuan-#{version}-linux.AppImage", target: "siyuan.AppImage"
    end

    livecheck do
      url "https://github.com/siyuan-note/siyuan"
      strategy :github_latest
    end

    zap trash: [
      "~/.cache/siyuan",
      "~/.config/siyuan",
    ]
  end

  name "SiYuan"
  desc "Local-first personal knowledge management system"
  homepage "https://github.com/siyuan-note/siyuan"

  auto_updates true
end
