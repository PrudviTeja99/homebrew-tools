cask "equibop" do
  version "3.3.8"
  sha256 arm:          "9673947cda4fce116bc4a0774cf3a09187c77ce535277fff791af68e9c65d10b",
         intel:        "9673947cda4fce116bc4a0774cf3a09187c77ce535277fff791af68e9c65d10b",
         arm64_linux:  "c360493e0c24be6326c452dd20b40ec0e71ab2d1b07cfad354ff8a045de850ac",
         x86_64_linux: "9ad2f553e01f27b619bd70d79af09ed4079a0654865415c2d94ad6ff9146d4ae"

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
