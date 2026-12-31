cask "localsr" do
  version "0.8.3-beta"
  sha256 arm:          "13084f6d4d6a77bc553925337b4f4f1fbf15b245203958e2b93e87a67303c0ee",
         intel:        "13084f6d4d6a77bc553925337b4f4f1fbf15b245203958e2b93e87a67303c0ee",
         x86_64_linux: "31d482b99208bf01108c85ddb77978a54ff93dd90a36de4d6065007918d939b3"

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
