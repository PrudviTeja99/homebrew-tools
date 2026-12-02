cask "scatter" do
  version "12.1.1"
  sha256 arm:          "b7db4b8bb63547e4313520fa906e149646ee4f7344d916921af5c57dc885ebc2",
         intel:        "b7db4b8bb63547e4313520fa906e149646ee4f7344d916921af5c57dc885ebc2",
         x86_64_linux: "ae38ffbe1e01f65f8a3789e0a777067b4677dd4d807e4dc1085fa59eba160354"

  on_macos do
    url "https://github.com/GetScatter/ScatterDesktop/releases/download/#{version}/mac-scatter-#{version}.dmg"

    app "Scatter.app"

    zap :not_required
  end
  on_linux do
    url "https://github.com/GetScatter/ScatterDesktop/releases/download/#{version}/linux-scatter-#{version}-x86_64.AppImage"

    depends_on arch: :x86_64

    app_image "linux-scatter-#{version}-x86_64.AppImage", target: "scatter.AppImage"

    zap trash: [
      "~/.cache/scatter",
      "~/.config/scatter",
    ]
  end

  name "Scatter"
  desc "Desktop wallet for EOS"
  homepage "https://get-scatter.com/"

  livecheck do
    url "https://github.com/GetScatter/ScatterDesktop"
    strategy :github_latest
  end
end
