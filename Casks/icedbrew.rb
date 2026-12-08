cask "icedbrew" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.39"
  sha256 arm64_linux:  "c70a9288004963438462a4dafd776cd2d7b0a31b1b5730434bd2e7298b8520aa",
         x86_64_linux: "de486c88b4bed0648945952a95113c9dc154b55c28b1d4f79ce673bc8d56f5e8"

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
