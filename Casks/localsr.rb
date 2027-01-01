cask "localsr" do
  version "0.8.4-beta"
  sha256 arm:          "9e0ae40cecc1ec4dd60a9e3f2b9f0963ad600d765b5914d7ece993ee36eeee3c",
         intel:        "9e0ae40cecc1ec4dd60a9e3f2b9f0963ad600d765b5914d7ece993ee36eeee3c",
         x86_64_linux: "2ccbffa0ce2ed9211d824432fb9f5ed3b0a48bae2c8078faf49a84aa85e8ff9f"

  on_macos do
    url "https://github.com/HerRei/local-upscale/releases/download/v#{version}/LocalSR-v#{version}-macOS-arm64.dmg"

    depends_on arch: :arm64
    depends_on macos: :sonoma

    app "LocalSR.app"

    zap :not_required
  end
  on_linux do
    url "https://github.com/HerRei/local-upscale/releases/download/v#{version}/LocalSR-v#{version}-Linux-CPU-x86_64.AppImage"

    depends_on arch: :x86_64

    app_image "LocalSR-v#{version}-Linux-CPU-x86_64.AppImage", target: "localsr.AppImage"

    zap trash: [
      "~/.cache/localsr",
      "~/.config/localsr",
    ]
  end

  name "LocalSR"
  desc "Offline image and video upscaler"
  homepage "https://localsr.com/"

  livecheck do
    url "https://github.com/HerRei/local-upscale"
    regex(/^v?(\d+(?:\.\d+)+(?:-[a-z0-9.]+)?)$/i)
    strategy :github_latest
  end

  auto_updates true
end
