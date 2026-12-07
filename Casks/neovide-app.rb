cask "neovide-app" do
  version "0.17.7"
  sha256 arm:          "58c48de2d87d2ee396ee119d11b14e29259d9395cd609128613ce3fc2191be84",
         intel:        "10a2b79461e3f28fa8deffbfa11c9eb5a001c7843921f516156eb6364945f0a4",
         x86_64_linux: "a880059e974c0d87c43efb50ef250f9b51d6802067d3a614ad29af89370a7b07"

  on_macos do
    arch arm: "aarch64", intel: "x86_64"

    url "https://github.com/neovide/neovide/releases/download/#{version}/Neovide-#{arch}-apple-darwin.dmg"

    app "Neovide.app"
    binary "#{appdir}/Neovide.app/Contents/MacOS/neovide"

    uninstall quit: "com.neovide.neovide"

    zap trash: [
      "~/Library/Application Support/neovide",
      "~/Library/Saved Application State/com.neovide.neovide.savedState",
    ]
  end
  on_linux do
    url "https://github.com/neovide/neovide/releases/download/#{version}/neovide.AppImage"

    depends_on arch: :x86_64

    app_image "neovide.AppImage", target: "neovide.AppImage"

    zap trash: [
      "~/.config/neovide",
      "~/.local/share/neovide",
    ]
  end

  name "Neovide"
  desc "No-nonsense Neovim graphical client"
  homepage "https://neovide.dev/"

  livecheck do
    url "https://github.com/neovide/neovide"
    strategy :github_latest
  end
end
