cask "tauritavern" do
  version "2.5.0"
  sha256 arm:          "727b91c7a5921777511c87d1af3df97d20eb84e633ebd026c02156bdb046411d",
         intel:        "877d1f6785208ad6ddbfbc55f7ec7ffcb6032033cbb40279ae58493f6a8e06f2",
         x86_64_linux: "362735476205cf938a88d3ab2af190de8626375e61a14550db83b33ec5168fc0"

  on_macos do
    arch arm: "arm64", intel: "x64"

    url "https://github.com/Darkatse/TauriTavern/releases/download/v#{version}/TauriTavern-#{version}-macos-#{arch}.dmg"

    app "TauriTavern.app"

    zap :not_required
  end
  on_linux do
    url "https://github.com/Darkatse/TauriTavern/releases/download/v#{version}/TauriTavern-#{version}-linux-x64.AppImage"

    depends_on arch: :x86_64

    app_image "TauriTavern-2.5.1-linux-x64.AppImage", target: "tauritavern.AppImage"

    zap trash: [
      "~/.cache/tauritavern",
      "~/.config/tauritavern",
    ]
  end

  name "TauriTavern"
  desc "SillyTavern-compatible native client"
  homepage "https://tauritavern.github.io/"

  livecheck do
    url "https://github.com/Darkatse/TauriTavern"
    strategy :github_latest
  end
end
