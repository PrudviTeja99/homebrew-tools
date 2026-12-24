cask "lattice" do
  version "0.38.0"
  sha256 arm:          "90afd1cd02340e4b6530cc1c7c5027efeb7bcd8ca69bccb04b468556b74ed25c",
         intel:        "1ca1792bd41563ed13a6b0ab4b926b42d2c3001c7ea7f212d96b585ca80c6bbe",
         x86_64_linux: "5a6f8076e65dd0103b739478168cc108c62af2fd23736763e9755cbb5f2eb8a0"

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
