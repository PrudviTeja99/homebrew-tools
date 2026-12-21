cask "lattice" do
  version "0.36.0"
  sha256 arm:          "7cd90374fc440e9e91672a1a3cf9acb3621d84e52dfd2fc0f8e72396bdd1659b",
         intel:        "3b0a2715b393a9e997ad481feabb3535ad9b10f9c6a399f6045dcf6dc6df78c1",
         x86_64_linux: "5d28d8bab92b483535b613470b8e1f632968148cad3162792505f3ead54455b0"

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
