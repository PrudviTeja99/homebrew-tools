cask "equibop" do
  version "3.3.6"
  sha256 arm:          "9686f0d6c6c03190585408526b7f69cf9efaf8d2f81ae2ef6c4e7fff6808a2b3",
         intel:        "9686f0d6c6c03190585408526b7f69cf9efaf8d2f81ae2ef6c4e7fff6808a2b3",
         arm64_linux:  "caa6980a3a938b8632f4f128cf7365d82346988fc651394d96f8bbb5e4a1c00a",
         x86_64_linux: "6fb064589116093dfaba8b2c941fa4093dbbca9cc29fa68be2105f87d824373f"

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
