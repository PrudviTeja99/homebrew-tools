cask "token-monitor" do
  version "0.114.0"
  sha256 arm:          "d8797feba5250b6392db7b2b4ca9d7f17d02bc3351ae629c02b01b0b3032b46a",
         intel:        "f2b6d3a3c5af7da12b8ac9eba0a23bde322b042e732e114fe87eb85996847cda",
         x86_64_linux: "b11708f0fbba1ad1f847dd23002123c74e37daaa514200e34b39dd6dd9d4bf27"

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
