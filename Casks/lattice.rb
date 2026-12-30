cask "lattice" do
  version "0.41.1"
  sha256 arm:          "3ce84097c78b1084d29205f1830c4bc4e01f480e07713e4f98336067205a5e46",
         intel:        "3bda2a4fd3fefdfcc2b6d88b311e77b399104d1f3ed7f39f4bc87b80907f9a86",
         x86_64_linux: "5cbada9b20b29e742892b53583ac745a99d56273b91a92f092d5aac8d8784589"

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
