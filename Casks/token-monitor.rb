cask "token-monitor" do
  version "0.101.0"
  sha256 arm:          "6e86c43fb3a5478e1720830c86ad85e10f1f749bae22c36653fc432e2b646e4e",
         intel:        "f4b332afeb25b4d1c2e12788056cfc696ecba46d4a58499980f441baf4f79f7a",
         x86_64_linux: "b834e3fa3faef6535fe1bf10d431168848aa1242bf1d2e55eba11a3739b9944c"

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
