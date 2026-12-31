cask "spotube" do
  version "6.1.0"
  sha256 arm:          "35b76ac272845cbcbbde7a5e4416b1c209d3eeed5479289d765a7a3b406ddba7",
         intel:        "da6cdb0312c7f39b9535248d8387eb7477f8c595b825f791ab8cb8c1bf84b98c",
         arm64_linux:  "3c2ad31d8b32fba2edf1cd387160728269e657e2a5fb37f6de0a648163c40162",
         x86_64_linux: "59be7b7181e22d51966bada914441f13c8634dd76f99aa93a6d68dc5c6fe30f8"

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
