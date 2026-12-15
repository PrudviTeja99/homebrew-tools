cask "icedbrew" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.43"
  sha256 arm64_linux:  "05461dada16bf0f84ff99e3d5614772cd100918409527d837aab19596bf37226",
         x86_64_linux: "9b1daf5abacbb0e5637361aafb930da790859e046ecb0ebec23dfbe011abbbc3"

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
