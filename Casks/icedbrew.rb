cask "icedbrew" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.36"
  sha256 arm64_linux:  "45430171a73ab6dbc5c0901d0250dde161a9c573cce535b7e345a7a7bc92bdba",
         x86_64_linux: "191be472f33344861b5b277b7d04fca8a17ebacb9de88561d03909cf8e2bf0b3"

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
