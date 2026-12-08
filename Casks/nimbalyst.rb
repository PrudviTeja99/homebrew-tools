cask "nimbalyst" do
  version "0.85.2"
  sha256 arm:          "cae76090672729f0cdcfeb353bad1ec1cc78e755ed42defed7f87bba9857ee9e",
         intel:        "31eae9240058730075323a03e1d866977734e1d562bd0d91e730475daa0a395e",
         x86_64_linux: "fad1a0fd253370415129a1ba8a2caf5bafa50330b9d3988a8c2095a8801676a8"

  on_macos do
    arch arm: "arm64", intel: "x64"

    url "https://github.com/Nimbalyst/nimbalyst/releases/download/v#{version}/Nimbalyst-macOS-#{arch}.dmg"

    depends_on macos: :ventura

    app "Nimbalyst.app"

    zap :not_required
  end
  on_linux do
    url "https://github.com/nimbalyst/nimbalyst/releases/download/v#{version}/Nimbalyst-Linux.AppImage"

    depends_on arch: :x86_64

    app_image "Nimbalyst-Linux.AppImage", target: "nimbalyst.AppImage"

    zap trash: [
      "~/.cache/nimbalyst",
      "~/.config/nimbalyst",
    ]
  end

  name "Nimbalyst"
  desc "Visual workspace for building with Codex and Claude Code"
  homepage "https://nimbalyst.com/"

  livecheck do
    url "https://github.com/Nimbalyst/nimbalyst"
    strategy :github_latest
  end
end
