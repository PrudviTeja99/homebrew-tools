cask "seamly2d" do
  version "2026.11.23.131"
  sha256 arm:          "8f5b75d8a9784522323ab4d5d629b3a9fb60006ccadd02fa710c2c569a8d1bb2",
         intel:        "8f5b75d8a9784522323ab4d5d629b3a9fb60006ccadd02fa710c2c569a8d1bb2",
         x86_64_linux: "3f8671c7cb54545111b8ad79365a64b2f1ea2e8f8b788f06103e7e3fccd1aba3"

  on_macos do
    url "https://github.com/FashionFreedom/Seamly2D/releases/download/v#{version}/Seamly2D-macos.zip"

    depends_on macos: :ventura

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
