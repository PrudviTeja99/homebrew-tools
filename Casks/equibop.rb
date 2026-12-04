cask "equibop" do
  version "3.3.5"
  sha256 arm:          "2eb6f60d5a1039d54b57c085ac078cd7ae5e2dfc8ef52b1a3a57b93bc5c64137",
         intel:        "2eb6f60d5a1039d54b57c085ac078cd7ae5e2dfc8ef52b1a3a57b93bc5c64137",
         arm64_linux:  "881779df57082186dfee566671dfb541fd41bd741a1f04707dd6cca9922556c8",
         x86_64_linux: "91e966db03800a5dee1555330d0936d64084dfa7e95e36e2030958f54623e137"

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
