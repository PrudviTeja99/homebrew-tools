cask "textus" do
  version "1.4.8"
  sha256 arm:          "c125f95f7ae3f4222810c0d6c4974ba581847391587ef42a5f9dcf288721963b",
         intel:        "e18d275329d58c2d19197b0185a53da2e17d2388fdfaa39b866137ca7b3b7e52",
         arm64_linux:  "b2059733a1a55e2da04a3c357310e506a5af98aef29fd76049e0ce6c9d4dfc2a",
         x86_64_linux: "eeb6e5d3bd00ea74ce856e5b85fe6a79238465cab9fbebf80e6387a3238de270"

  on_macos do
    arch arm: "aarch64", intel: "x64"

    url "https://github.com/CatVinci-Studio/Textus/releases/download/v#{version}/Textus_#{version}_#{arch}.dmg"

    app "Textus.app"

    zap :not_required
  end
  on_linux do
    on_arm do
      url "https://github.com/CatVinci-Studio/Textus/releases/download/v#{version}/Textus_#{version}_aarch64.AppImage"
      app_image "Textus_1.4.10_aarch64.AppImage", target: "textus.AppImage"
    end
    on_intel do
      url "https://github.com/CatVinci-Studio/Textus/releases/download/v#{version}/Textus_#{version}_amd64.AppImage"
      app_image "Textus_1.4.10_amd64.AppImage", target: "textus.AppImage"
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
