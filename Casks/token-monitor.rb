cask "token-monitor" do
  version "0.111.0"
  sha256 arm:          "3b3afe117462ea8da9877eb879a94ce4a15593d3315b3d5297768ba7f23ae37f",
         intel:        "b75928402b7c9ad8119aba449f7217684ccd3b84c6d6ae86fdf18e8989bc6970",
         x86_64_linux: "b10366c6ba4888e592f59e6a493aa21c084b4bca7e7f0cb5032c87f202932a1e"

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
