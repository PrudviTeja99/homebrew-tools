cask "picgo" do
  version "3.0.5"
  sha256 arm:          "a98a87a9fb2a6d52c981ab9c70e0dedf87d711289d2fa040676231e13b2bdf6e",
         intel:        "8d25999fa88e73c750800d2e2926b16e45e5f4a07e39e55b3996518b8dfc981d",
         arm64_linux:  "6ab87843446b2025b7b6a4ac69e23e17e08baebe719642c2bfc12e438b6ba604",
         x86_64_linux: "296d44b326ab986064afb611f381465e06542860ec606ff654c3e423c0daa39b"

  on_macos do
    arch arm: "arm64", intel: "x64"

    url "https://github.com/Molunerfinn/PicGo/releases/download/v#{version}/PicGo-#{version}-#{arch}.dmg"

    depends_on macos: :monterey

    app "PicGo.app"

    zap :not_required
  end
  on_linux do
    on_arm do
      url "https://github.com/Molunerfinn/PicGo/releases/download/v#{version}/PicGo-#{version}-arm64.AppImage"
      app_image "PicGo-#{version}-arm64.AppImage", target: "picgo.AppImage"
    end
    on_intel do
      url "https://github.com/Molunerfinn/PicGo/releases/download/v#{version}/PicGo-#{version}-x86_64.AppImage"
      app_image "PicGo-#{version}-x86_64.AppImage", target: "picgo.AppImage"
    end

    zap trash: [
      "~/.cache/picgo",
      "~/.config/picgo",
    ]
  end

  name "PicGo"
  desc "Tool for uploading images"
  homepage "https://picgo.app/"

  livecheck do
    url "https://github.com/Molunerfinn/PicGo"
    strategy :github_latest
  end
end
