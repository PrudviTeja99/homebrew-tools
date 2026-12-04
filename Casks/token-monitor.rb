cask "token-monitor" do
  version "0.105.0"
  sha256 arm:          "06034a5b7135368d8ecf5388a44f8139835954af6176be0e71510679a6c136f8",
         intel:        "31491efb64222a56765a1262a7a415b25bd8031faf5980ac66cdeaa635cab220",
         x86_64_linux: "57505f8f39c183cf40cd1b3bcfa51613de1c4b8b262717e7c4ffa1cb76269043"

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

    app_image "Token-Monitor-0.103.0.AppImage", target: "token-monitor.AppImage"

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
