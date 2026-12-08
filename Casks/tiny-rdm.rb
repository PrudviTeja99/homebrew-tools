cask "tiny-rdm" do
  version "1.2.7"
  sha256 arm:          "aaebc58a1f97505743bf05f2ab1cfc5e7c3e5841d90266ad836eaab74435f1a3",
         intel:        "3d8e61fa474ae50b61e41a623841fcdd7629615fa105758f2840fff75fe857ad",
         x86_64_linux: "f543eb53fad3c232c9da39d75733e8d9bf9317a5dd9b044997552396374b075e"

  on_macos do
    arch arm: "arm64", intel: "intel"

    url "https://github.com/tiny-craft/tiny-rdm/releases/download/v#{version}/TinyRDM_#{version}_mac_#{arch}.dmg"

    app "Tiny RDM.app"

    zap trash: [
      "~/.tiny-rdm",
      "~/Library/Application Support/TinyRDM",
    ]
  end
  on_linux do
    url "https://github.com/tiny-craft/tiny-rdm/releases/download/v#{version}/tiny-rdm_#{version}_linux_amd64.AppImage"

    depends_on arch: :x86_64

    app_image "tiny-rdm_#{version}_linux_amd64.AppImage", target: "tiny-rdm.AppImage"

    zap trash: [
      "~/.config/TinyRDM",
      "~/.tiny-rdm",
    ]
  end

  name "Tiny RDM"
  desc "Modern lightweight cross-platform Redis desktop manager"
  homepage "https://github.com/tiny-craft/tiny-rdm"

  livecheck do
    url :url
    strategy :github_latest
  end
end
