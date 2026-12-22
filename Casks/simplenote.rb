cask "simplenote" do
  version "2.27.3"
  sha256 arm:          "d8d54c6a1b89eba8a7ff7c0ea2bafaff9d77c5bb49ac189b575c1d1f2337b8e0",
         intel:        "d8d54c6a1b89eba8a7ff7c0ea2bafaff9d77c5bb49ac189b575c1d1f2337b8e0",
         arm64_linux:  "da36a2f9620e35f0f6b2ac25c20612a0634eb290c2cda91469e8efedf5eaaf9e",
         x86_64_linux: "798f19f365db3e051e5237112b4b7a466bf1fbccf20d01fbdc4f953d18b09ef7"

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
