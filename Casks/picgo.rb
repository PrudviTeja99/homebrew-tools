cask "picgo" do
  version "3.1.0"
  sha256 arm:          "982de0552ea16f06393803240785eee34ba95a6549a2edcb44faedf6deeb9a95",
         intel:        "75a9a6340151fd3374732c63ed36e6bf200364edd6df766b9acfa092ff1ab762",
         arm64_linux:  "7c19593745efdb55956e4fd2b7ccec2d16ff81e84c1e4a68f4fd943dce54a1ed",
         x86_64_linux: "b747027f7fdcea415840cf0e27317f5abe99f65727a2bd6cf1940f32cabbc135"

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
