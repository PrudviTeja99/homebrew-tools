cask "ppsspp-app" do
  version "1.20.4"
  sha256 arm:          "fb32a215861a293c28f641bf47f3164766ba512214025f4457796c8d14242665",
         intel:        "fb32a215861a293c28f641bf47f3164766ba512214025f4457796c8d14242665",
         arm64_linux:  "18c1d515fd99b0b10ca5fa8cbab192f6d4c9d8a10381e16f5de8fb8f9d39bbe1",
         x86_64_linux: "661c098e6b7f7610171a57b7c533ce8bba6f2312b71e76d61e850461973eba21"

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
