cask "siyuan" do
  version "3.9.0"
  sha256 arm:          "a3cb855432725b1cbec8a7fe74bb9c61b11fcffc62933f7f59a03154cea62817",
         intel:        "86170dfa4d8b7f6d211613a3a2995383d9eb02cdd63fd6fa0e83fffd5303a918",
         arm64_linux:  "42adeebe9e320f5ec496636415c6f35a1eed53a00611bde6da05d7982514d181",
         x86_64_linux: "2c6848d0c22c3a1f0fe32eb6e0853616c3812bba2dcedba48768c69f3425d82c"

  on_macos do
    arch arm: "-arm64"

    url "https://github.com/siyuan-note/siyuan/releases/download/v#{version}/siyuan-#{version}-mac#{arch}.dmg"

    depends_on macos: :monterey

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
