cask "simplex" do
  version "7.1.10"
  sha256 arm:          "e17d3989c81a004439ffea7c47a6c93e0e94ddba791190b919201c3a78e86127",
         intel:        "3d7c60b29275bd2705f155beb809ffa602fc1fea7bf4ef6cc21211f8974b6345",
         arm64_linux:  "851ea673d8b1a0a44cb1b4868645cd08a8106571329f791e280bda9051ede8ad",
         x86_64_linux: "84d1fe6eb4e29eb97c5b636e33a8452e5260c32b329c434476bdb5bd42da683c"

  on_macos do
    arch arm: "aarch64", intel: "x86_64"

    url "https://github.com/simplex-chat/simplex-chat/releases/download/v#{version}/simplex-desktop-macos-#{arch}.dmg"

    app "SimpleX.app"

    zap trash: [
      "~/Library/Preferences/chat.simplex.app.plist",
      "~/Library/Saved Application State/chat.simplex.app.savedState",
    ]
  end
  on_linux do
    on_arm do
      url "https://github.com/simplex-chat/simplex-chat/releases/download/v#{version}/simplex-desktop-aarch64.AppImage"
      app_image "simplex-desktop-aarch64.AppImage", target: "simplex.AppImage"
    end
    on_intel do
      url "https://github.com/simplex-chat/simplex-chat/releases/download/v#{version}/simplex-desktop-x86_64.AppImage"
      app_image "simplex-desktop-x86_64.AppImage", target: "simplex.AppImage"
    end

    zap trash: [
      "~/.cache/simplex",
      "~/.config/simplex",
    ]
  end

  name "SimpleX Chat"
  desc "Messenger for SimpleX protocol"
  homepage "https://simplex.chat/"

  livecheck do
    url "https://github.com/simplex-chat/simplex-chat"
    strategy :github_latest
  end
end
