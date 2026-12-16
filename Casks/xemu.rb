cask "xemu" do
  version "0.8.141"
  sha256 arm:          "7c0b69484da52f3a11d35064fdcf91b0e4c3c8ed3e97d64542a8ae8b61027807",
         intel:        "7c0b69484da52f3a11d35064fdcf91b0e4c3c8ed3e97d64542a8ae8b61027807",
         arm64_linux:  "fce28ca310bc465948a5dae904e85679b50290045c0a4fe0cd33709df2f0c614",
         x86_64_linux: "0e274471558e4a894e7d95e212a92fe33b22ae4bb283798a78b12139b10ba6e3"

  on_macos do
    url "https://github.com/xemu-project/xemu/releases/download/v#{version}/xemu-#{version}-macos-universal.zip"

    app "xemu.app"

    zap trash: [
      "~/Library/Application Support/xemu",
      "~/Library/Preferences/xemu.app.0.plist",
      "~/Library/Saved Application State/xemu.app.0.savedState",
    ]
  end
  on_linux do
    arch arm: "aarch64", intel: "x86_64"

    url "https://github.com/xemu-project/xemu/releases/download/v#{version}/xemu-#{version}-#{arch}.AppImage"

    app_image "xemu-#{version}-#{arch}.AppImage", target: "xemu.AppImage"

    zap trash: [
      "~/.config/xemu",
      "~/.local/share/xemu",
    ]
  end

  name "Xemu"
  desc "Original Xbox emulator"
  homepage "https://xemu.app/"

  livecheck do
    url "https://github.com/xemu-project/xemu"
    strategy :github_latest
  end
end
