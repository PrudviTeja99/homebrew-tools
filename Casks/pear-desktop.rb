cask "pear-desktop" do
  arch arm: "-arm64"

  version "3.12.1"
  sha256 arm:          "81392bd1e1dfe56befa7373c4b0a31fe8972cc6bb36edc55aa923dde183bce78",
         intel:        "573021f8fd8c9fad4c38b65d17de007f6a973ada66aa931a03d8bc028b009ee9",
         arm64_linux:  "0ad8d8727881da7ab722e8911d4ff8647c593078a28020c93b6a0b7b92b3700c",
         x86_64_linux: "d3e09561bde57cc847d5c4adda5b44c65398439f1530fe5fc08229ad126d275e"

  on_macos do
    url "https://github.com/pear-devs/pear-desktop/releases/download/v#{version}/YouTube-Music-#{version}#{arch}.dmg"

    app "YouTube Music.app"

    uninstall quit: "com.github.th-ch.youtube-music"

    zap trash: [
      "~/Library/Application Support/YouTube Music",
      "~/Library/Preferences/com.github.th-ch.youtube-music.plist",
      "~/Library/Saved Application State/com.github.th-ch.youtube-music.savedState",
    ]
  end
  on_linux do
    url "https://github.com/pear-devs/pear-desktop/releases/download/v#{version}/YouTube-Music-#{version}#{arch}.AppImage"

    app_image "YouTube-Music-#{version}#{arch}.AppImage", target: "pear-desktop.AppImage"

    zap trash: [
      "~/.config/YouTube Music",
      "~/.local/share/YouTube Music",
    ]
  end

  name "Pear Desktop"
  name "YouTube Music"
  desc "Cross-platform desktop YouTube Music client with built-in plugins"
  homepage "https://github.com/pear-devs/pear-desktop"

  livecheck do
    url "https://github.com/pear-devs/pear-desktop"
    strategy :github_latest
  end
end
