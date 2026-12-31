cask "nimbalyst" do
  version "0.88.1"
  sha256 arm:          "a44338cbc023eafdd98289482e612bb1b67441bcb1d272c2abf8e903643432ae",
         intel:        "34311fc6d03814ac6ee40438a5500d4075b580fd83d95c1b33f20b701c0c8569",
         x86_64_linux: "842a41bf53aebd6ca1e96b612ce71f37c4da5650b2b5b46c0f56003999e175fe"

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
