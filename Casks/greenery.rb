cask "greenery" do
  version "1.0.0"
  sha256 arm:          "c95bce16d9597234374504d081b77a332b67c5edb196a3116428f97384d90572",
         intel:        "c95bce16d9597234374504d081b77a332b67c5edb196a3116428f97384d90572",
         x86_64_linux: "1d8fc1e82e8b49230427e1dbc1ecf5e8941519a89e764f4d7e0aad5b7b53a243"

  on_macos do
    url "https://github.com/GreenfireInc/Releases.Greenery/releases/download/v#{version}/Greenery.#{version}.zip"

    app "Greenery.app"

    zap :not_required
  end
  on_linux do
    url "https://github.com/GreenfireInc/Releases.Greenery/releases/download/v#{version}/Greenery.#{version}.AppImage"

    depends_on arch: :x86_64

    app_image "Greenery.#{version}.AppImage", target: "greenery.AppImage"

    zap trash: [
      "~/.cache/greenery",
      "~/.config/greenery",
    ]
  end

  name "Greenery"
  desc "Cryptocurrency bookkeeping and accounting wallet"
  homepage "https://www.greenery.finance/"

  livecheck do
    url "https://github.com/GreenfireInc/Releases.Greenery"
    strategy :github_latest
  end
end
