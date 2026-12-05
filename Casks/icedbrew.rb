cask "icedbrew" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.38"
  sha256 arm64_linux:  "86192745b12ac0e0c4f91ecaefdb6f15b8bfe45929ae23a20a7f138c82d4ae31",
         x86_64_linux: "4a08c46564bd9ce913ec0f16e0f33a963e0d070c5bd15c92272b978a6b052b39"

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
