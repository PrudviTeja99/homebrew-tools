cask "token-monitor" do
  version "0.113.0"
  sha256 arm:          "e4403cfead33516c2db4413c39769d1ebf320d9923072f6e0a0906d8deebbc41",
         intel:        "3ac0d59174e3b0cdf924beadefa0c91b6b0d0424cbb23192e578d0ce2bc0e68f",
         x86_64_linux: "d0c22b501347f0474b229727fc17b27b3299a0ae02111a5933e40874162b30da"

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
