cask "textus" do
  version "1.4.11"
  sha256 arm:          "94fe942d85b1c5f4fccdf7cccccb3ef0093ec605f3537dd55deaf5840487c26d",
         intel:        "ff3a20462176ba3533121ddcf8c7657b07431484e953a7253f187d901b54966c",
         arm64_linux:  "e53b8b5adcb940cb0c4e4a4eebbd9a65f48e80ee9c914b823b8601da3d459f3f",
         x86_64_linux: "9fa4441d8ef9e35f3c62c0fe896802913819445aeb62ce8eae07d5d35239601d"

  on_macos do
    arch arm: "aarch64", intel: "x64"

    url "https://github.com/CatVinci-Studio/Textus/releases/download/v#{version}/Textus_#{version}_#{arch}.dmg"

    app "Textus.app"

    zap :not_required
  end
  on_linux do
    on_arm do
      url "https://github.com/CatVinci-Studio/Textus/releases/download/v#{version}/Textus_#{version}_aarch64.AppImage"
      app_image "Textus_#{version}_aarch64.AppImage", target: "textus.AppImage"
    end
    on_intel do
      url "https://github.com/CatVinci-Studio/Textus/releases/download/v#{version}/Textus_#{version}_amd64.AppImage"
      app_image "Textus_#{version}_amd64.AppImage", target: "textus.AppImage"
    end

    zap trash: [
      "~/.cache/textus",
      "~/.config/textus",
    ]
  end

  name "Textus"
  desc "Writing environment for Markdown with AI writing tools"
  homepage "https://textus.md/"

  livecheck do
    url "https://github.com/CatVinci-Studio/Textus"
    strategy :github_latest
  end

  auto_updates true
end
