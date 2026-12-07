cask "sunshine" do
  version "2026.914.233613"
  sha256 arm:          "795f03a389c5726f9a7b15f501dc1ddf204b442cae565859ac83aae027a9e07c",
         intel:        "764b11674babac0cd838c2883359207a481c462f355ccbfd1ec91f6d44672101",
         arm64_linux:  "d352134d9e6161ac1e3d7d1699fb0e5eff0a3460eee4d5cc131d52b04cb91152",
         x86_64_linux: "6f80297a853bcf8cda114ff131b5c0a8c9a4d96a2a9c3dee1f04c39c54206846"

  on_macos do
    arch arm: "arm64", intel: "x86_64"

    url "https://github.com/LizardByte/Sunshine/releases/download/v#{version}/Sunshine-macOS-#{arch}.dmg"

    app "Sunshine.app"

    uninstall quit: "dev.lizardbyte.app.Sunshine"

    zap trash: [
      "~/.config/sunshine",
      "~/Library/Application Support/Sunshine",
      "~/Library/Preferences/dev.lizardbyte.app.Sunshine.plist",
    ]
  end
  on_linux do
    arch arm: "aarch64", intel: "x86_64"

    url "https://github.com/LizardByte/Sunshine/releases/download/v#{version}/Sunshine_#{version}_#{arch}.AppImage"

    app_image "Sunshine_#{version}_#{arch}.AppImage", target: "sunshine.AppImage"

    zap trash: "~/.config/sunshine"
  end

  name "Sunshine"
  desc "Self-hosted game stream host for Moonlight"
  homepage "https://app.lizardbyte.dev/Sunshine/"

  livecheck do
    url "https://github.com/LizardByte/Sunshine"
    strategy :github_latest
  end
end
