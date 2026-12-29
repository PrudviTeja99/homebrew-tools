cask "token-monitor" do
  version "0.116.0"
  sha256 arm:          "381368453639777170ea7cfcee3c1c882c15315eb318b14afaf9091e379bd9b8",
         intel:        "197b1c3ee2137c36345416c60ccde6ad2e9c40f4f94bff5ec6dc8a3ec28a91d6",
         x86_64_linux: "1806748327593b176fd36a15b1c5807b8f864966b5f018664bc452769dd0d7c3"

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
