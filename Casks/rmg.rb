cask "rmg" do
  version "0.9.1"
  sha256 x86_64_linux: "48e7730857239a0003c8694caf7c115d3a15bf53d60a327b271871ec907cfc13"

  url "https://github.com/Rosalie241/RMG/releases/download/v#{version}/RMG-Portable-Linux64-v#{version}.AppImage"
  name "RMG"
  name "Rosalie's Mupen GUI"
  desc "Nintendo 64 emulator"
  homepage "https://github.com/Rosalie241/RMG"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :x86_64
  depends_on :linux

  app_image "RMG-Portable-Linux64-v#{version}.AppImage", target: "rmg.AppImage"

  zap trash: [
    "~/.cache/RMG",
    "~/.config/RMG",
    "~/.local/share/RMG",
  ]
end
