cask "icedbrew" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.18"
  sha256 arm64_linux:  "c22ed02d8e78818d612f9719eb63299b993c0140bf38c6dbf3ce61d04399ca6f",
         x86_64_linux: "7c0ed856539d47608294821a59772fd4a1fc9d2114b49a8afc149e8a3fbca0ea"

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
