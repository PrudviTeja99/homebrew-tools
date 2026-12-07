cask "lmms" do
  version "1.2.2"
  sha256 arm:          "bcf9d6693cf4000df4a4c705afb8bbaa30a3caf4e146939c983cc31eecb66eb0",
         intel:        "bcf9d6693cf4000df4a4c705afb8bbaa30a3caf4e146939c983cc31eecb66eb0",
         x86_64_linux: "6cdc45a0699b8cd85295c49bcac03fcce6f3d8ffd7da23d646d0cb4258869b76"

  on_macos do
    url "https://github.com/LMMS/lmms/releases/download/v#{version}/lmms-#{version}-mac10.14.dmg"

    app "LMMS.app"

    zap trash: [
          "~/.lmmsrc.xml",
          "~/Library/Saved Application State/io.lmms.savedState",
        ],
        rmdir: "~/Documents/lmms"

    caveats do
      requires_rosetta
    end
  end
  on_linux do
    url "https://github.com/LMMS/lmms/releases/download/v#{version}/lmms-#{version}-linux-x86_64.AppImage"

    depends_on arch: :x86_64

    app_image "lmms-#{version}-linux-x86_64.AppImage", target: "lmms.AppImage"

    zap trash: "~/.lmmsrc.xml",
        rmdir: "~/Documents/lmms"
  end

  name "LMMS"
  desc "Music production software"
  homepage "https://lmms.io/"

  livecheck do
    url "https://github.com/LMMS/lmms"
    strategy :github_latest
  end
end
