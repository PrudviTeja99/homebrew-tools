cask "spotube" do
  version "6.3.0"
  sha256 arm:          "e74716cd9936ef6ca4e5775ed9a0ab80fd32f27634bf608897d7805d250eac14",
         intel:        "ade9a09ab3ae59f9b654c511e3188846c15c308dcf4d68b534c42f9bdb5f1bfd",
         arm64_linux:  "b1a997b82a508aaf5b122b161415c86a3ed57229835fc6ed0f212d9b6a19eb49",
         x86_64_linux: "83729d21ee9d8f8e80f083d43f7f05431cf68a8fad20a7d4f1cac846a3be3caf"

  on_macos do
    arch arm: "apple-silicon", intel: "intel"

    url "https://github.com/KRTirtho/spotube/releases/download/v#{version}/Spotube-macos-#{arch}.dmg"

    depends_on macos: :monterey

    app "Spotube.app"

    uninstall quit: "org.spotube.spotube"

    zap trash: [
      "~/Library/Application Support/org.spotube.spotube",
      "~/Library/Caches/org.spotube.spotube",
      "~/Library/Preferences/org.spotube.spotube.plist",
    ]
  end
  on_linux do
    arch arm: "aarch64", intel: "x86_64"

    url "https://github.com/KRTirtho/spotube/releases/download/v#{version}/Spotube-linux-#{arch}.AppImage"

    app_image "Spotube-linux-#{arch}.AppImage", target: "spotube.AppImage"

    zap trash: [
      "~/.cache/spotube",
      "~/.config/spotube",
      "~/.local/share/spotube",
    ]
  end

  name "Spotube"
  desc "Open-source cross-platform music client"
  homepage "https://spotube.krtirtho.dev/"

  livecheck do
    url "https://github.com/KRTirtho/spotube"
    strategy :github_latest
  end
end
