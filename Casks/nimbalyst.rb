cask "nimbalyst" do
  version "0.84.5"
  sha256 arm:          "124f4c5981252b6d3ac31f7942467156c5dec7d5ff490172b17c881edaa1ba5e",
         intel:        "2755cdfd9d74f14f05e3c77d2ce4a7b83a71e5dbf9a66367d1ca547e9fa8f74e",
         x86_64_linux: "c03737b198fcf52c3bf7b7af083036299b31d42ccca1673aacec6cf09031a805"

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
