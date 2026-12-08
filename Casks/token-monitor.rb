cask "token-monitor" do
  version "0.108.0"
  sha256 arm:          "d8f7420408cee3cd6c795d82adda0712bceac95237d4ed7a928eaaefff7bacb7",
         intel:        "46b470f6513682779d7203cc23f3eea61a65f4881ccbfc89db6fb8488f8dd435",
         x86_64_linux: "0c4e173ee4aef3c93de983911611c29ff6989b10c17549c12eec4df5a865584c"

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
