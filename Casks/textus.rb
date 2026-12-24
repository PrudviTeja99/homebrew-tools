cask "textus" do
  version "1.5.1"
  sha256 arm:          "6ce1fb31dedc67c632229006d4d8a8490acf425ec5a9120e16e708630e794777",
         intel:        "c5d06604c10a412c8caf76d85285258b741634ff358159d585a7a8c3e6b365dc",
         arm64_linux:  "62c5405f076d355595afb50170bebc979cb5b5bd27f203b8b51bc4b19417c316",
         x86_64_linux: "38670bed971ee680d3dd2bbb1495797f03ee88ca5a82f5f070f1fe10b794f614"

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
