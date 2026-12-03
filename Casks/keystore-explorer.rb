cask "keystore-explorer" do
  version "5.7.1"
  sha256 arm:          "11bf9c73606df8d3fa7a781e1348258a39801f55b674564f57739ad5c21476f5",
         intel:        "34d4f7dbf3714d508e8f5bcb5b54baeea74c533757b95a2586afdd5316b6717f",
         x86_64_linux: "63f95ed567d6af2f77f29f77138892cd78bf83ad66eb46314dd115d11d817226"

  on_macos do
    arch arm: "arm64", intel: "x64"

    url "https://github.com/kaikramer/keystore-explorer/releases/download/v#{version}/kse-#{version.no_dots}-#{arch}.dmg"

    livecheck do
      url "https://keystore-explorer.org/version.txt"
      regex(/(\d+(?:\.\d+)+)/i)
    end
    app "KeyStore Explorer.app"

    zap trash: [
      "~/Library/Preferences/org.kse.keystore-explorer.plist",
      "~/Library/Saved Application State/org.kse.keystore-explorer.savedState",
    ]
  end
  on_linux do
    url "https://github.com/kaikramer/keystore-explorer/releases/download/v#{version}/kse-571-x86_64.AppImage"

    livecheck do
      url "https://github.com/kaikramer/keystore-explorer"
      strategy :github_latest
    end

    depends_on arch: :x86_64

    app_image "kse-571-x86_64.AppImage", target: "keystore-explorer.AppImage"

    zap trash: [
      "~/.cache/keystore-explorer",
      "~/.config/keystore-explorer",
    ]
  end

  name "KeyStore Explorer"
  desc "GUI replacement for the Java command-line utilities keytool and jarsigner"
  homepage "https://keystore-explorer.org/"
end
