cask "token-monitor" do
  version "0.115.0"
  sha256 arm:          "23790faf6ea1e08aa3e405971caca3988eaceec3b79f773e1abd038c76bdc968",
         intel:        "50524d17374d576b19524416109c97618206067e6ea2e4e1719785a2250d1de1",
         x86_64_linux: "112c6a7bc1a0e934853031b9b409cf3ca2e15dc8ac40b74db379621f55b60a03"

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
