cask "xemu" do
  version "0.8.140"
  sha256 arm:          "7453f0af9c4d1e9dabefe2fbb2b6c25ef79b4f26231d322ab9a8335e26901985",
         intel:        "7453f0af9c4d1e9dabefe2fbb2b6c25ef79b4f26231d322ab9a8335e26901985",
         arm64_linux:  "0bbd10478ec5f69ebb5d1d2444f3c50777ab1da1c0af1a060773babb4d90c4d6",
         x86_64_linux: "99f620d51e95d757348665073acdcb7c6ab41119322841a23f0379203016479f"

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
