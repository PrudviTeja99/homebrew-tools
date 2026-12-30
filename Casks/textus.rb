cask "textus" do
  version "1.5.3"
  sha256 arm:          "fb653aa8fb9f17252a2cda3ceef786552ada341bff4544f77a811a4dd2cd126b",
         intel:        "6a945c198c6aadaf57963e1f965216cf3e854b73889d6fa1bf71b48bd0365502",
         arm64_linux:  "11d542ea72212d16f254bd9c8c7e4e641fbbc4f0713fa6a206c87b99c09c8457",
         x86_64_linux: "3deba63ae8f81a65c2cf8161a3eddbabfdd272dd3dabe0559c651d7762e65bca"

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
