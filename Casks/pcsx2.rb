cask "pcsx2" do
  version "2.8.2"
  sha256 arm:          "3ed9eb40a33eae67134142c24255a079be444f0616ca29575a04a37981f7d426",
         intel:        "3ed9eb40a33eae67134142c24255a079be444f0616ca29575a04a37981f7d426",
         x86_64_linux: "0c46bb6a88aa2782b10853a7b07cf3387ba99cbef2b966372cd2315b8571abea"

  on_macos do
    url "https://github.com/PCSX2/pcsx2/releases/download/v#{version}/pcsx2-v#{version}-macos-Qt.tar.xz"

    app "PCSX2-v#{version}.app", target: "PCSX2.app"

    uninstall quit: "net.pcsx2.pcsx2"

    zap trash: [
      "~/Library/Application Support/PCSX2",
      "~/Library/Preferences/net.pcsx2.pcsx2.plist",
      "~/Library/Saved Application State/net.pcsx2.pcsx2.savedState",
    ]

    caveats do
      requires_rosetta
    end
  end
  on_linux do
    url "https://github.com/PCSX2/pcsx2/releases/download/v#{version}/pcsx2-v#{version}-linux-appimage-x64-Qt.AppImage"

    depends_on arch: :x86_64

    app_image "pcsx2-v#{version}-linux-appimage-x64-Qt.AppImage", target: "pcsx2.AppImage"

    zap trash: [
      "~/.cache/PCSX2",
      "~/.config/PCSX2",
    ]
  end

  name "PCSX2"
  desc "PlayStation 2 emulator"
  homepage "https://pcsx2.net/"

  livecheck do
    url "https://api.pcsx2.net/v1/stableReleases?pageSize=1"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
    strategy :json do |json, regex|
      json["data"]&.map do |release|
        next unless release.dig("assets", "MacOS")

        release["version"]&.[](regex, 1)
      end
    end
  end
end
