cask "icedbrew" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.46"
  sha256 arm64_linux:  "64e5690dbbf3e9695f681eb863f85d3300a8dcd8a4ed8860c7a7ff5bc2ff46f0",
         x86_64_linux: "b172f1dcff875bd5c59e85c04a1513dc97b4af3378651b7eaeaf90b52795b630"

  url "https://github.com/PrudviTeja99/icedbrew/releases/download/#{version}/icedbrew-#{version}-#{arch}.AppImage"
  name "IcedBrew"
  desc "Universal Linux GUI manager for Homebrew formulae and Linux casks"
  homepage "https://github.com/PrudviTeja99/icedbrew"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :linux

  app_image "icedbrew-#{version}-#{arch}.AppImage", target: "icedbrew.AppImage"

  zap trash: [
    "~/.cache/icedbrew",
    "~/.config/icedbrew",
    "~/.local/share/icedbrew",
  ]
end
