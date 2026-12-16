cask "ladybird" do
  version "2026.51.0"
  sha256 arm:          "5031256a0e3eed6dac7ba4d19663ece62e88362ceac03d3b749ab91eb140540d",
         arm64_linux:  "53834b513ea5206b8d2acc9fffb711a30ce68670a3fd8cdf0bd13a560aa27db1",
         x86_64_linux: "553cf614e2f60fc8dc5a0c953b8c47c1b2c9c732cf721f185aa981c1e26a5190"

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
