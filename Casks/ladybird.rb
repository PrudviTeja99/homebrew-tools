cask "ladybird" do
  version "2026.53.0"
  sha256 arm:          "cf4109ec1f93da976143209d164e365f4bf5ae0e3d16a27d79339ed33f553d30",
         arm64_linux:  "5f5f59ce500b424d3364c77c333f1ce3aed2f54cb0302c712b1dcc1b28b0694f",
         x86_64_linux: "9afb46466be0ee72a936a8300e0a0c050c8bc0c2cefa3e737aaac84b98c84813"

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
