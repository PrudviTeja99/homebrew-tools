cask "token-monitor" do
  version "0.107.0"
  sha256 arm:          "7b840c5be3ff488c5617a42d6632a69f96d583035016f17a71fe9b6a949a6cd8",
         intel:        "2bf7c0a3eab1fb3bdd117f252e36854ae04e5d403e5f4586f70dd9a86896d030",
         x86_64_linux: "f2f3151c7b877548953861a496536cff3489ca917b47990161ab4f32bc7a9e35"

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
