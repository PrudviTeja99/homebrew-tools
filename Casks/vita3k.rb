cask "vita3k" do
  version :latest
  sha256 :no_check

  on_macos do
    arch arm: "-arm64"

    url "https://github.com/Vita3K/Vita3K/releases/download/continuous/macos#{arch}-latest.dmg"

    app "Vita3K.app"

    uninstall quit: "com.github.Vita3K.Vita3K"

    zap trash: [
      "~/Library/Application Support/Vita3K",
      "~/Library/Preferences/com.github.Vita3K.Vita3K.plist",
    ]
  end
  on_linux do
    arch arm: "aarch64", intel: "x86_64"

    url "https://github.com/Vita3K/Vita3K/releases/download/continuous/Vita3K-#{arch}.AppImage"

    app_image "Vita3K-#{arch}.AppImage", target: "vita3k.AppImage"

    zap trash: [
      "~/.cache/Vita3K",
      "~/.config/Vita3K",
      "~/.local/share/Vita3K",
    ]
  end

  name "Vita3K"
  desc "PlayStation Vita emulator"
  homepage "https://vita3k.org/"
end
