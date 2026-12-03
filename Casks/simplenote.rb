cask "simplenote" do
  version "2.27.1"
  sha256 arm:          "6ff36e3488ea2fb1e8c4bb20f6646a76c3caeb91b7d90c7d31ec421383e68903",
         intel:        "6ff36e3488ea2fb1e8c4bb20f6646a76c3caeb91b7d90c7d31ec421383e68903",
         arm64_linux:  "29be97e689eb126d0bd1f2a1d40577b9fbe91c45923f7017b666a8cc53fb4eea",
         x86_64_linux: "91544f51e3c2553edaf8ea37ab0d4083451e636b2d6a74dc3e654a8e333d3123"

  on_macos do
    url "https://github.com/Automattic/simplenote-electron/releases/download/v#{version}/Simplenote-macOS-#{version}.dmg"

    app "Simplenote.app"

    zap :not_required
  end
  on_linux do
    on_arm do
      url "https://github.com/Automattic/simplenote-electron/releases/download/v#{version}/Simplenote-linux-#{version}-arm64.AppImage"
      app_image "Simplenote-linux-2.27.2-arm64.AppImage", target: "simplenote.AppImage"
    end
    on_intel do
      url "https://github.com/Automattic/simplenote-electron/releases/download/v#{version}/Simplenote-linux-#{version}-x86_64.AppImage"
      app_image "Simplenote-linux-2.27.2-x86_64.AppImage", target: "simplenote.AppImage"
    end

    zap trash: [
      "~/.cache/simplenote",
      "~/.config/simplenote",
    ]
  end

  name "Simplenote"
  desc "React client for Simplenote"
  homepage "https://github.com/Automattic/simplenote-electron"

  livecheck do
    url "https://github.com/Automattic/simplenote-electron"
    strategy :github_latest
  end
end
