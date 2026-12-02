cask "equibop" do
  version "3.3.4"
  sha256 arm:          "7af68c2c1554207ac8edf47c58086674ede355307eb7603784a634247f9f7e7d",
         intel:        "7af68c2c1554207ac8edf47c58086674ede355307eb7603784a634247f9f7e7d",
         arm64_linux:  "8f7a77b54cd8c431dfe659cbc4661f27508649b2d0aaa5d51a70b553928acc35",
         x86_64_linux: "f0f191ed55793347c8a5adcdd3fd9a420cf0999dbd0091a3aaf836f8eef2c7a7"

  on_macos do
    url "https://github.com/Equicord/Equibop/releases/download/v#{version}/Equibop-#{version}-universal.dmg"

    depends_on macos: :ventura

    app "equibop.app"

    zap :not_required
  end
  on_linux do
    on_arm do
      url "https://github.com/Equicord/Equibop/releases/download/v#{version}/Equibop-#{version}-arm64.AppImage"
      app_image "Equibop-#{version}-arm64.AppImage", target: "equibop.AppImage"
    end
    on_intel do
      url "https://github.com/Equicord/Equibop/releases/download/v#{version}/Equibop-#{version}.AppImage"
      app_image "Equibop-#{version}.AppImage", target: "equibop.AppImage"
    end

    zap trash: [
      "~/.cache/equibop",
      "~/.config/equibop",
    ]
  end

  name "Equibop"
  desc "Custom Discord App"
  homepage "https://github.com/Equicord/Equibop"

  livecheck do
    url "https://github.com/Equicord/Equibop"
    strategy :github_latest
  end

  auto_updates true
end
