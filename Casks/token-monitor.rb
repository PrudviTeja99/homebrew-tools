cask "token-monitor" do
  version "0.112.0"
  sha256 arm:          "1a7cb137100c3dbdc601253e744a19b406114671cd5f836e43d07679cbf4347f",
         intel:        "7534860dadd9ad3aaded251fcda56b2e2036c71346badab9723e5facbf5ed6fa",
         x86_64_linux: "fc243bb5ec44caf352efd984b5771a62db54de396db241e6081a7837f076258b"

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
