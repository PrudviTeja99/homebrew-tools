cask "ladybird" do
  version "2026.53.1"
  sha256 arm:          "6a5818eb8981e74a6600ec1a8768ffba6c88e5d2a300bb8ddc891cb0d5caf845",
         arm64_linux:  "77dbc86a1d6b02b4492e9f90e65478bf0a52a068e840b7670028fbfaf46e9df8",
         x86_64_linux: "d2ed57842f116037c9009bb205bc0153a6bb4aa241362e04ce22238d80bbab1e"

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
