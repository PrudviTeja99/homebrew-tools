cask "protonup-qt" do
  version "2.16.0"
  sha256 x86_64_linux: "862a717502f0b9601f23e849a4b4dfe3d69aed7e7ca262cf1bdc4a553f8de7ec"

  url "https://github.com/DavidoTek/ProtonUp-Qt/releases/download/v#{version}/ProtonUp-Qt-#{version}-x86_64.AppImage"
  name "ProtonUp-Qt"
  desc "Install and manage Proton-GE and compatibility tools"
  homepage "https://davidotek.github.io/protonup-qt/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :x86_64
  depends_on :linux

  app_image "ProtonUp-Qt-#{version}-x86_64.AppImage", target: "protonup-qt.AppImage"

  zap trash: [
    "~/.cache/ProtonUp-Qt",
    "~/.config/ProtonUp-Qt",
  ]
end
