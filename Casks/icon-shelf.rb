cask "icon-shelf" do
  version "0.1.28"
  sha256 arm:          "f1d730568828de64d564ef2e103abbb4e88599ddd52b971edcbbd84da7d08a25",
         intel:        "10ae5e9ea61a9cf852dd7371a13fc1d255b86422c16b9c30aa26d6d1de999f36",
         x86_64_linux: "038c526e4aca29a1b7fa93d241e308023ca60b0c91714d6d974028c215943a9a"

  on_macos do
    arch arm: "-arm64"

    url "https://github.com/Icon-Shelf/icon-shelf/releases/download/v#{version}/Icon-Shelf-#{version}#{arch}.dmg"

    app "Icon Shelf.app"

    zap :not_required
  end
  on_linux do
    url "https://github.com/Icon-Shelf/icon-shelf/releases/download/v#{version}/Icon-Shelf-#{version}.AppImage"

    depends_on arch: :x86_64

    app_image "Icon-Shelf-#{version}.AppImage", target: "icon-shelf.AppImage"

    zap trash: [
      "~/.cache/icon-shelf",
      "~/.config/icon-shelf",
    ]
  end

  name "Icon Shelf"
  desc "Icon manager for web developers"
  homepage "https://icon-shelf.github.io/"

  livecheck do
    url "https://github.com/Icon-Shelf/icon-shelf"
    strategy :github_latest
  end

  auto_updates true
end
