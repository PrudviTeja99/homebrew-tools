cask "icedbrew" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.47"
  sha256 arm64_linux:  "b7ea82c0c97044f3b03dc2cd6de88f11e99f399ef85225b5e4726c402b49a025",
         x86_64_linux: "3da28ce553fa4590b916f6bbf3a79d79ffa7fbbdc10f299be26ad6ad14d20fa4"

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
