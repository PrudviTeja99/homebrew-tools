cask "supersonic" do
  version "0.22.1"
  sha256 arm:          "54c6bc05216f428a34fffeb739c982cae9d23ff423c8826e381a2ee6fde6d78a",
         intel:        "983be4516e140b0691e47063f803c2e0b01eb886334480548c06a5fb694fc875",
         x86_64_linux: "245c82219007429a0e0f5c921fcf966180fc7754ce6e55b32a710b2a49899c5f"

  on_macos do
    arch arm: "arm64", intel: "x64"

    url "https://github.com/dweymouth/supersonic/releases/download/v#{version}/Supersonic-#{version}-mac-#{arch}.zip"

    app "Supersonic.app"

    uninstall quit: "io.github.supersonic-app.supersonic"

    zap trash: [
      "~/Library/Application Support/supersonic",
      "~/Library/Preferences/io.github.supersonic-app.supersonic.plist",
    ]
  end
  on_linux do
    url "https://github.com/dweymouth/supersonic/releases/download/v#{version}/Supersonic-#{version}-linux-x64.AppImage"

    depends_on arch: :x86_64

    app_image "Supersonic-#{version}-linux-x64.AppImage", target: "supersonic.AppImage"

    zap trash: [
      "~/.cache/supersonic",
      "~/.config/supersonic",
    ]
  end

  name "Supersonic"
  desc "Lightweight desktop client for Subsonic and Jellyfin music servers"
  homepage "https://github.com/dweymouth/supersonic"

  livecheck do
    url "https://github.com/dweymouth/supersonic"
    strategy :github_latest
  end
end
