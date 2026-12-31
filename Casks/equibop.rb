cask "equibop" do
  version "3.3.9"
  sha256 arm:          "c51411b63a824b1be4066318a503f4523599856a9d1f9fc0f61506f51ee95602",
         intel:        "c51411b63a824b1be4066318a503f4523599856a9d1f9fc0f61506f51ee95602",
         arm64_linux:  "3f4cbce1402fc073c2a64f1064a74f6d3bac711747469999be035f43a699f2ac",
         x86_64_linux: "d0d05d0217136be64b5b5dc2bb92e598f02754c99e4606af9bf97d60e3358cdf"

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
