cask "token-monitor" do
  version "0.106.0"
  sha256 arm:          "e695e5e9db473c05e52f815ab1aa5260fbb77514109a7aee335eb32509404b76",
         intel:        "af63be57abe0da12492e40f71696bdc07c022d1a4e21da8baa935e7301633ec5",
         x86_64_linux: "ad1f46925f8aede846928230c2a582e1bf83a44168983e62c2729ebf1af480ba"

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
