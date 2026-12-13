cask "token-monitor" do
  version "0.109.0"
  sha256 arm:          "89897d15cbbd8f160fbbec2cbde764343e2370c473954320f096ad90d4df8818",
         intel:        "fceca5e0392ca56ab537aefde4fb6153a1f26973d09326dbd40a598a529f417b",
         x86_64_linux: "5bf955bf29afe396b60df8ce4e64b6b7fbb96344744bbebec73cbda206c1401f"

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
