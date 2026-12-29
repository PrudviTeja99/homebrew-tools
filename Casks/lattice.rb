cask "lattice" do
  version "0.41.0"
  sha256 arm:          "4ad65d4c6e73c44ec4d91cbb2afe53908e4bebf89d5e11ccb92c3d992bf8f9ac",
         intel:        "ee5dd73b2f9979ad5d81e32379459ae198fdb3114ab0a21c719908850320d360",
         x86_64_linux: "1045ebc9af2cbfe4402432bb932345636e2ef47db0e309b4d6018ec3305b4412"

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
