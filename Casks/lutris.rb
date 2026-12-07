cask "lutris" do
  version "0.5.23"
  sha256 x86_64_linux: "8c13069836dbffa4fc2b474f46dcfe9fc7d8279dbd6cbaf0e5c20854dba96128"

  url "https://github.com/lutris/lutris/releases/download/v#{version}/Lutris-#{version}-x86_64.AppImage"
  name "Lutris"
  desc "Open-source gaming platform"
  homepage "https://lutris.net/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :linux
  depends_on arch: :x86_64

  app_image "Lutris-#{version}-x86_64.AppImage", target: "lutris.AppImage"

  zap trash: [
    "~/.cache/lutris",
    "~/.config/lutris",
    "~/.local/share/lutris",
  ]
end
