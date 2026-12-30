cask "token-monitor" do
  version "0.117.0"
  sha256 arm:          "b4f281af7b088fd43cd78ba975d7613f0817adfc3d0a506c8026ef76d3b5df2b",
         intel:        "d97e52c294062c163de6f8a77810bcacd8718926ada45cbc19f8870fb346959b",
         x86_64_linux: "2f4e88379f554ad6702513e7ea4354ac7bc61f433a7df4b0248c8e0b662872c9"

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
