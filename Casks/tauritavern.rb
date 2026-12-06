cask "tauritavern" do
  version "2.5.1"
  sha256 arm:          "8e2aab892b4aff92f8211f5dd299f3e915c65f7c38b90053fbb5c43a96dfb389",
         intel:        "089d48d79f7fd3ef2c8e75f999b438411dcda7b43bd139701af7e5f9b6c28cc6",
         x86_64_linux: "9f0dfff783558dcff59fe66193c70cbb356ad72b9aaea216c28d07459ba786f9"

  on_macos do
    arch arm: "arm64", intel: "x64"

    url "https://github.com/Darkatse/TauriTavern/releases/download/v#{version}/TauriTavern-#{version}-macos-#{arch}.dmg"

    app "TauriTavern.app"

    zap :not_required
  end
  on_linux do
    url "https://github.com/Darkatse/TauriTavern/releases/download/v#{version}/TauriTavern-#{version}-linux-x64.AppImage"

    depends_on arch: :x86_64

    app_image "TauriTavern-#{version}-linux-x64.AppImage", target: "tauritavern.AppImage"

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
