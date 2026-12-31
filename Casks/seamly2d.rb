cask "seamly2d" do
  version "2026.12.28.131"
  sha256 arm:          "49c98d7c5fbdedc942b24684f202d009c730ffb0eb842b4b4c6591c46137f124",
         intel:        "49c98d7c5fbdedc942b24684f202d009c730ffb0eb842b4b4c6591c46137f124",
         x86_64_linux: "ba2775926177b06304ee9f149df3520a7e47823f90d81d7d2c28e35bc9ab2820"

  on_macos do
    url "https://github.com/FashionFreedom/Seamly2D/releases/download/v#{version}/Seamly2D-macos.zip"

    depends_on macos: :ventura

    container nested: "Seamly2D.dmg"

    app "Seamly2D.app"

    zap :not_required
  end
  on_linux do
    url "https://github.com/FashionFreedom/Seamly2D/releases/download/v#{version}/Seamly2D-x86_64.AppImage"

    depends_on arch: :x86_64

    app_image "Seamly2D-x86_64.AppImage", target: "seamly2d.AppImage"

    zap trash: [
      "~/.cache/seamly2d",
      "~/.config/seamly2d",
    ]
  end

  name "Seamly2D"
  desc "Pattern making software"
  homepage "https://seamly.io/"

  livecheck do
    url "https://github.com/FashionFreedom/Seamly2D"
    strategy :github_latest
  end
end
