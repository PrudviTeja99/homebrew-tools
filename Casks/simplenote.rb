cask "simplenote" do
  version "2.27.2"
  sha256 arm:          "0080503aed133ed392533df17c2cd42bbe4709ff7500c520ed55e77b9323e179",
         intel:        "0080503aed133ed392533df17c2cd42bbe4709ff7500c520ed55e77b9323e179",
         arm64_linux:  "902965a06b0e4762dd1aa852b5cbefc8fa0e6f9dc44094c20343e37874d2dbe0",
         x86_64_linux: "31a5faef11e0d51b33145a2e99b11f010a2dea1dcc9ee182f49a8ac77025640d"

  on_macos do
    url "https://github.com/Automattic/simplenote-electron/releases/download/v#{version}/Simplenote-macOS-#{version}.dmg"

    app "Simplenote.app"

    zap :not_required
  end
  on_linux do
    on_arm do
      url "https://github.com/Automattic/simplenote-electron/releases/download/v#{version}/Simplenote-linux-#{version}-arm64.AppImage"
      app_image "Simplenote-linux-#{version}-arm64.AppImage", target: "simplenote.AppImage"
    end
    on_intel do
      url "https://github.com/Automattic/simplenote-electron/releases/download/v#{version}/Simplenote-linux-#{version}-x86_64.AppImage"
      app_image "Simplenote-linux-#{version}-x86_64.AppImage", target: "simplenote.AppImage"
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
