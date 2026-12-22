cask "nimbalyst" do
  version "0.87.2"
  sha256 arm:          "fca47c36bb9059c27e1716278421e3b084b3fd64a95e30c8402b144fadd016ba",
         intel:        "d976ac41067589b31dc0688fa4e7bbb5daa1d7c96b7e7d797563473a36902159",
         x86_64_linux: "94e4dd6b36850a3f2915925e895c86f9431a04aa86145c385f8d960f18284160"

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
