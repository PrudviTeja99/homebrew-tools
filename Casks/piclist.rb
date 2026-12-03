cask "piclist" do
  version "3.6.1"
  sha256 arm:          "81bbcd1e3e332c255b57957308743860b7b233f429a4bebd97dbaa29af48c63b",
         intel:        "91485fd9c97ce0da1ef212f7f744aa7aa2726339b32b30f17ed4fece636eadd6",
         arm64_linux:  "607da8731064192730125e510fdc43a3556b73479fc90425dfcea429b09c5938",
         x86_64_linux: "72f9e9f083e7d27a7195592a7e12d7764e7e81c14da268b5788764ba0135ef6a"

  on_macos do
    arch arm: "arm64", intel: "x64"

    url "https://github.com/Kuingsmile/PicList/releases/download/v#{version}/PicList-#{version}-#{arch}.dmg"

    depends_on macos: :monterey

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
