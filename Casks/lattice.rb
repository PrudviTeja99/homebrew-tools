cask "lattice" do
  version "0.40.1"
  sha256 arm:          "1a3c9a4cf2d5265869bf293b8200f1bbc5d01b7df19a60384f7f43278485ec43",
         intel:        "14800fc9236fb0e154845c1b605835baa0a26c904b8b617602eff54f54906a3a",
         x86_64_linux: "e7af2b00df6ed0acd472851c1c86fdade560ea0d226ca6231b01bf7c4c2a58a8"

  on_macos do
    arch arm: "aarch64", intel: "x64"

    url "https://github.com/lattice-writer/lattice/releases/download/v#{version}/Lattice-native_#{version}_#{arch}.dmg"

    depends_on macos: :sonoma

    app "Lattice.app"

    zap trash: [
          "~/Library/Application Support/app.leo1oel.lattice",
          "~/Library/Application Support/app.leo1oel.researchwriter",
          "~/Library/Caches/app.leo1oel.researchwriter",
          "~/Library/Logs/app.leo1oel.researchwriter",
          "~/Library/Preferences/app.leo1oel.researchwriter.plist",
          "~/Library/WebKit/app.leo1oel.researchwriter",
        ],
        rmdir: "~/Documents/Lattice Tutorials"
  end
  on_linux do
    url "https://github.com/lattice-writer/lattice/releases/download/v#{version}/Lattice_#{version}_amd64.AppImage"

    depends_on arch: :x86_64

    app_image "Lattice_#{version}_amd64.AppImage", target: "lattice.AppImage"

    zap trash: [
      "~/.cache/lattice",
      "~/.config/lattice",
    ]
  end

  name "Lattice"
  desc "LaTeX editor"
  homepage "https://lattice-writer.github.io/lattice/"

  livecheck do
    url "https://github.com/lattice-writer/lattice"
    strategy :github_latest
  end

  auto_updates true
end
