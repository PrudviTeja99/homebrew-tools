cask "gdevelop" do
  version "5.7.290"
  sha256 arm:          "1dad6c9b7dae4cf5b5f33d87cd35ab6701f1579d63408a13a3c7dfd87c10408e",
         intel:        "1dad6c9b7dae4cf5b5f33d87cd35ab6701f1579d63408a13a3c7dfd87c10408e",
         arm64_linux:  "b5bcd4c19522671d4288e46fd4a392dde0d62b2008fd97b360588bcf2ce0a965",
         x86_64_linux: "7169172017f9183e8895336086ac4fdfab9f73f40283ac4b22f0cf79568011b5"

  on_macos do
    url "https://github.com/4ian/GDevelop/releases/download/v#{version}/GDevelop-#{version.major}-#{version}-universal.dmg"

    depends_on macos: :ventura

    app "GDevelop #{version.major}.app"

    zap :not_required
  end
  on_linux do
    on_arm do
      url "https://github.com/4ian/GDevelop/releases/download/v#{version}/GDevelop-5-#{version}-arm64.AppImage"
      app_image "GDevelop-5-#{version}-arm64.AppImage", target: "gdevelop.AppImage"
    end
    on_intel do
      url "https://github.com/4ian/GDevelop/releases/download/v#{version}/GDevelop-5-#{version}.AppImage"
      app_image "GDevelop-5-#{version}.AppImage", target: "gdevelop.AppImage"
    end

    zap trash: [
      "~/.cache/gdevelop",
      "~/.config/gdevelop",
    ]
  end

  name "GDevelop"
  desc "Open-source, cross-platform game engine designed to be used by everyone"
  homepage "https://gdevelop.io/"

  livecheck do
    url "https://github.com/4ian/GDevelop"
    strategy :github_latest
  end
end
