cask "token-monitor" do
  version "0.110.0"
  sha256 arm:          "087fa953c2fb0ef3c29dc8ca51293bbd902149c2dbe5eac7dedea53249bd95df",
         intel:        "5c2b39414b032879cbdad00d6f3ff2174f0948d0fb33677e92e0bbb1809dc7bd",
         x86_64_linux: "8635e66c8448556c58b9ffc3d904c3b5b7d8b0de3d586fcb5ede1ecaf4de6bca"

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
