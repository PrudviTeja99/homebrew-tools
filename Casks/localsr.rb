cask "localsr" do
  version "0.6.4-beta"
  sha256 arm:          "5929b887aa56b4189ef0083d816627fe86db21f4eb361585c759b4d152dc367e",
         intel:        "5929b887aa56b4189ef0083d816627fe86db21f4eb361585c759b4d152dc367e",
         x86_64_linux: "39562e799cae046a3748c26e2f666bdb436530e850ed9572aa5aaa8d6a6564de"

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
    strategy :github_latest
  end

  auto_updates true
end
