cask "nethlink" do
  version "1.7.0"
  sha256 arm:          "4f1ac76b976ecd0c8856cd637e6dd4054baa50dbb4e7e0c606f1535c5a855afc",
         intel:        "a50f8a463c9ccdf79c4107e181a531a327cd5dfcf7a2ff816504c50fe9d52bdb",
         x86_64_linux: "77f77f061c014606be7452a782eb4aeae71b3192cc2cde076c5fb1f8b77f8333"

  on_macos do
    arch arm: "arm64", intel: "x64"

    url "https://github.com/NethServer/nethlink/releases/download/v#{version}/nethlink-#{version}-#{arch}.dmg"

    app "NethLink.app"

    zap :not_required
  end
  on_linux do
    url "https://github.com/NethServer/nethlink/releases/download/v#{version}/nethlink-#{version}.AppImage"

    depends_on arch: :x86_64

    app_image "nethlink-#{version}.AppImage", target: "nethlink.AppImage"

    zap trash: [
      "~/.cache/nethlink",
      "~/.config/nethlink",
    ]
  end

  name "NethLink"
  desc "Link NethServer systems and provide remote access tools"
  homepage "https://github.com/NethServer/nethlink"

  livecheck do
    url "https://github.com/NethServer/nethlink"
    strategy :github_latest
  end

  auto_updates true
end
