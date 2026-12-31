cask "ppsspp-app" do
  version "2.0.2"
  sha256 arm:          "c331e06f6560e897eab5b1bba860a6845f65df998df4e3e3a1acdbdb9912bba4",
         intel:        "c331e06f6560e897eab5b1bba860a6845f65df998df4e3e3a1acdbdb9912bba4",
         arm64_linux:  "c16bf0c39663395a30b84847a1e0dd001c0ca4241f436afb96fcd2828ab47202",
         x86_64_linux: "39c8fbfa9f36794d92f674213e02c5c5ba3a3accab1cb72c6c7c1eb4f2887298"

  on_macos do
    url "https://github.com/hrydgard/ppsspp/releases/download/v#{version}/PPSSPPSDL-macOS-v#{version}.zip"

    depends_on macos: :monterey

    app "PPSSPPSDL.app"

    uninstall quit: "org.ppsspp.ppsspp"

    zap trash: [
      "~/.config/ppsspp",
      "~/Library/Application Support/PPSSPP",
      "~/Library/Saved Application State/org.ppsspp.ppsspp.savedState",
    ]
  end
  on_linux do
    arch arm: "aarch64", intel: "x86_64"

    url "https://github.com/hrydgard/ppsspp/releases/download/v#{version}/PPSSPP-v#{version}-anylinux-#{arch}.AppImage"

    app_image "PPSSPP-v#{version}-anylinux-#{arch}.AppImage", target: "ppsspp.AppImage"

    zap trash: "~/.config/ppsspp"
  end

  name "PPSSPP"
  desc "PlayStation Portable emulator"
  homepage "https://www.ppsspp.org/"

  livecheck do
    url "https://github.com/hrydgard/ppsspp"
    strategy :github_latest
  end
end
