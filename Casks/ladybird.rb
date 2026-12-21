cask "ladybird" do
  version "2026.51.2"
  sha256 arm:          "fa00b04d2ad7f18c5bbc8e1f725e32e17a69cbc93c291cfc9d5c71714b6eae43",
         arm64_linux:  "67aa785374d2d357f6e3310b3b4ed0b248401cfc88ead81f425391a9cb2a2bbd",
         x86_64_linux: "4e0bff73fc36dd42d5a626a5d56d4910b2d2e05ece7bff8da9eba9bf998d5a3d"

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
