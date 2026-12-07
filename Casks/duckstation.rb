cask "duckstation" do
  version :latest
  sha256 :no_check

  on_macos do
    url "https://github.com/stenzek/duckstation/releases/download/latest/duckstation-mac-release.zip"

    app "DuckStation.app"

    uninstall quit: "com.github.stenzek.duckstation"

    zap trash: [
      "~/Library/Application Support/DuckStation",
      "~/Library/Preferences/com.github.stenzek.duckstation.plist",
    ]
  end
  on_linux do
    arch arm: "arm64", intel: "x64"

    url "https://github.com/stenzek/duckstation/releases/download/latest/DuckStation-#{arch}.AppImage"

    app_image "DuckStation-#{arch}.AppImage", target: "duckstation.AppImage"

    zap trash: [
      "~/.config/duckstation",
      "~/.local/share/duckstation",
    ]
  end

  name "DuckStation"
  desc "PlayStation 1 emulator focused on playability and accuracy"
  homepage "https://www.duckstation.org/"
end
