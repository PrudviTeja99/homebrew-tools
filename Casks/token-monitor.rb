cask "token-monitor" do
  version "0.118.0"
  sha256 arm:          "f519f8aff94847cb58711f1609002c4a08d485cc11873e7fd6169e24a4c8732b",
         intel:        "4da694a99e66153c5d29662dfcc8b71fd3429544499353b6631ce40682b272e0",
         x86_64_linux: "65c6f22fe1ac398efcd70ce152c06fa9ac4c0727f2033afb212a96f5190c4ef0"

  on_macos do
    arch arm: "arm64", intel: "x64"

    url "https://github.com/Javis603/token-monitor/releases/download/v#{version}/Token-Monitor-#{version}-#{arch}.dmg"

    depends_on macos: :ventura

    app "Token Monitor.app"

    zap :not_required
  end
  on_linux do
    url "https://github.com/Javis603/token-monitor/releases/download/v#{version}/Token-Monitor-#{version}.AppImage"

    depends_on arch: :x86_64

    app_image "Token-Monitor-#{version}.AppImage", target: "token-monitor.AppImage"

    zap trash: [
      "~/.cache/token-monitor",
      "~/.config/token-monitor",
    ]
  end

  name "Token Monitor"
  desc "Monitor token usage, costs, and limits across AI coding tools"
  homepage "https://javis-ai.com/token-monitor/"

  livecheck do
    url "https://github.com/Javis603/token-monitor"
    strategy :github_latest
  end

  auto_updates true
end
