cask "nimbalyst" do
  version "0.86.4"
  sha256 arm:          "318fe367084e596099fc8feb0a19b075d62d45d54325cc4991487bcb47a0886a",
         intel:        "33812dd291ac396d1912d25d69d7df979bade8bc751aea20237fe315ea043d1c",
         x86_64_linux: "e1bdf64e1cc19f12beda65b98276cf8d6a7c9e8a58550cd346e544fab78e72ae"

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
