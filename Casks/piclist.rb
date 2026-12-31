cask "piclist" do
  version "3.7.1"
  sha256 arm:          "c791b77e37f1766b95dad15c8e1fd1f2518465fa44a4daf96602d7c7f1a7c7f1",
         intel:        "9ece5b44712304bf934d00ea1795ac509cbd49022010d31eb2485dcb1b1c38e6",
         arm64_linux:  "d952130352597a3516bfc0a0920db2fcaf02fc2388ad7aabbc47efb446dbefe2",
         x86_64_linux: "988212b030184f170f7da97b680b90ab08beb86d6ec095da94b114de4b9dc2c6"

  on_macos do
    arch arm: "arm64", intel: "x64"

    url "https://github.com/Kuingsmile/PicList/releases/download/v#{version}/PicList-#{version}-#{arch}.dmg"

    depends_on macos: :ventura

    app "PicList.app"

    zap :not_required
  end
  on_linux do
    on_arm do
      url "https://github.com/Kuingsmile/PicList/releases/download/v#{version}/PicList-#{version}-arm64.AppImage"
      app_image "PicList-#{version}-arm64.AppImage", target: "piclist.AppImage"
    end
    on_intel do
      url "https://github.com/Kuingsmile/PicList/releases/download/v#{version}/PicList-#{version}-x86_64.AppImage"
      app_image "PicList-#{version}-x86_64.AppImage", target: "piclist.AppImage"
    end

    zap trash: [
      "~/.cache/piclist",
      "~/.config/piclist",
    ]
  end

  name "PicList"
  desc "Cloud storage manager tool"
  homepage "https://piclist.cn/"

  livecheck do
    url "https://github.com/Kuingsmile/PicList"
    strategy :github_latest
  end

  auto_updates true
end
