cask "equibop" do
  version "3.3.7"
  sha256 arm:          "f2e701ec602ee44b717fcb0e4b76b8fe9cc23d09b7ba1efb7d0dea019fd2e99b",
         intel:        "f2e701ec602ee44b717fcb0e4b76b8fe9cc23d09b7ba1efb7d0dea019fd2e99b",
         arm64_linux:  "370ed1623e9abd6bce414a66f9871722feedd3365f4aaf149ad96bb20bfd2a73",
         x86_64_linux: "844151fd92acd6e26570c56374a15c9b997263a90e766d505d1766fc5dec973a"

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
