cask "token-monitor" do
  version "0.104.0"
  sha256 arm:          "3303b780de5c1676ad253502f746e5d092739ff34b6a4a8a3bd856dad7ac6c5e",
         intel:        "8ebb8ae96af99be783f33684e4826cf7a17cbc73a3e6197a8baa942e2dfe3e5f",
         x86_64_linux: "7bbd2a6771f873d1c9be473978bb77c6f84f47b87b88c0b818dae2748a4ee6a7"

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
