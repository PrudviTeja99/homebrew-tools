cask "geoda" do
  version "1.22.1"
  sha256 arm:          "c58ca95992fc93391b02c4cb5fa1597ac0bb73b03884007685893a53a6ca0a38",
         intel:        "c7333a3eed56406284ead2de69deaa833e9df81f74f2ff57a8d5952077ef52db",
         x86_64_linux: "51a60fe3deb5b9ef486ed4b0ee51aa4e252d8977df6c560e6d9dd32710a0bf9f"

  on_macos do
    arch arm: "arm64", intel: "x86_64"

    url "https://github.com/GeoDaCenter/geoda/releases/download/v#{version.csv.first}/GeoDa#{release_version}-#{arch}-Installer.dmg"

    depends_on macos: :sequoia

    app "GeoDa.app"

    zap :not_required
  end
  on_linux do
    url "https://github.com/GeoDaCenter/geoda/releases/download/v#{version}/GeoDa-#{version}-x86_64.AppImage"

    depends_on arch: :x86_64

    app_image "GeoDa-#{version}-x86_64.AppImage", target: "geoda.AppImage"

    zap trash: [
      "~/.cache/geoda",
      "~/.config/geoda",
    ]
  end

  name "GeoDa"
  desc "Spatial analysis, statistics, autocorrelation and regression"
  homepage "https://geodacenter.github.io/"

  livecheck do
    url "https://github.com/GeoDaCenter/geoda"
    strategy :github_latest
  end
end
