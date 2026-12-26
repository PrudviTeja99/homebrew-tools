cask "rmg" do
  version "0.9.2"
  sha256 x86_64_linux: "c67d6558db85acfa98937a343cf0fbcf54f9336dc979f8178980a400ca2ac0bc"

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
