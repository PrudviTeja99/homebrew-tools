cask "freeshow" do
  version "1.6.8"
  sha256 arm:          "5851c6c6d7f24d15b869e6d3dffc4f7bc750a5b805c6f4818f866a1782955065",
         intel:        "542dbe3e152fc1922097cdc6daa17a357865ca9caa5ae7bd20207981b7ffa602",
         arm64_linux:  "8b676cdda88ebbd89ec0643d94db7f68996013e2d46e5150da774affe8a1d79c",
         x86_64_linux: "7f828069cb1b563af79b796a74fe4a69ce56bf43f700becc2bc1b7ae4ae9cade"

  on_macos do
    arch arm: "arm64", intel: "x64"

    url "https://github.com/ChurchApps/FreeShow/releases/download/v#{version}/FreeShow-#{version}-#{arch}.zip"

    depends_on macos: :ventura

    app "FreeShow.app"

    zap :not_required
  end
  on_linux do
    on_arm do
      url "https://github.com/ChurchApps/FreeShow/releases/download/v#{version}/FreeShow-#{version}-arm64.AppImage"
      app_image "FreeShow-#{version}-arm64.AppImage", target: "freeshow.AppImage"
    end
    on_intel do
      url "https://github.com/ChurchApps/FreeShow/releases/download/v#{version}/FreeShow-#{version}-x86_64.AppImage"
      app_image "FreeShow-#{version}-x86_64.AppImage", target: "freeshow.AppImage"
    end

    zap trash: [
      "~/.cache/freeshow",
      "~/.config/freeshow",
    ]
  end

  name "FreeShow"
  desc "Presentation software"
  homepage "https://freeshow.app/"

  livecheck do
    url "https://github.com/ChurchApps/FreeShow"
    strategy :github_latest
  end

  auto_updates true
end
