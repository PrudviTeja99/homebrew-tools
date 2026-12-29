cask "textus" do
  version "1.5.2"
  sha256 arm:          "28e83b7c5b94d620152a6309c0f9a95a7abcc3e2e7da155278f2c6da049aa51a",
         intel:        "564a543bef5ed61f17f03d97fff7b54ee6d6e22e97bd484b6bf652fd0423b069",
         arm64_linux:  "4e0de429d7030acaf170c9b962f6c198a37a39164ba76b8b7ff47eff4616b25f",
         x86_64_linux: "2d23f0c1bfc5ff3ebfd7eae4aa958c97766e9978bfdc3c96a72d34107bbfef74"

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
