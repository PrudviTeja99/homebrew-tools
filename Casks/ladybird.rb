cask "ladybird" do
  version "2026.50.2"
  sha256 arm:          "7c4c6ea2993e3f0f49abf9f01f5e423013f215d7cfc025e6d1d8ed22219dcc0c",
         arm64_linux:  "b33b86a556446d8b5b149e2a9cd50a4d025fde9b98e6f720d88df77934759da0",
         x86_64_linux: "beaef05c8bfb3317b489185598f3c584f5d04f4176f06e341ef5fcd2af71348b"

  on_macos do
    url "https://download.ladybird.org/macos/#{version}/ladybird-#{version}-macOS-arm64.dmg"

    livecheck do
      url "https://download.ladybird.org/macos/appcast.xml"
      strategy :sparkle
    end

    depends_on arch: :arm64
    depends_on macos: :sonoma

    app "Ladybird.app"

    uninstall quit: "org.ladybird.Ladybird"

    zap trash: [
      "~/Library/Application Support/Ladybird",
      "~/Library/Caches/Ladybird",
      "~/Library/Preferences/Ladybird",
      "~/Library/Preferences/org.ladybird.Ladybird.plist",
    ]
  end
  on_linux do
    arch arm: "aarch64", intel: "x86_64"

    url "https://download.ladybird.org/linux/#{version}/ladybird-#{version}-Linux-#{arch}.AppImage"

    livecheck do
      url "https://github.com/LadybirdBrowser/ladybird"
      strategy :github_latest
    end

    app_image "ladybird-#{version}-Linux-#{arch}.AppImage", target: "ladybird.AppImage"

    zap trash: [
      "~/.cache/ladybird",
      "~/.config/ladybird",
      "~/.local/share/Ladybird",
    ]
  end

  name "Ladybird"
  desc "Web browser"
  homepage "https://ladybird.org/"

  auto_updates true
end
