cask "icedbrew" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.27"
  sha256 arm64_linux:  "3ff6e597c69e8ff1430c5bd6646e967d5cc8693b850be805ea1fee4da3d32155",
         x86_64_linux: "9086caa3e1f58e6c5e359f2b98425a15b8d1012f627713a3f772d735a3e2987b"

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
