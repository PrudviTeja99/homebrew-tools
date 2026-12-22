cask "trilium-notes" do
  version "0.108.1"
  sha256 arm:          "acd11097066a3ce3944001fbbe9dd8514b1051b11a21fc86c9465f625ee857a6",
         intel:        "1418204349dc2f655e18acc1faf78eebb65a59265f8f90a574be606c9844844c",
         arm64_linux:  "8ea7fe95b5d2e21dde00e9fe48d5b411cd8737b94dec0ff8e026348850e652c5",
         x86_64_linux: "00c36d2092d4df71d773b8b96505bd866038ccc849c4dc69256f93492433fecb"

  on_macos do
    arch arm: "arm64", intel: "x64"

    url "https://github.com/TriliumNext/Trilium/releases/download/v#{version}/TriliumNotes-v#{version}-macos-#{arch}.dmg"

    depends_on macos: :ventura

    app "Trilium Notes.app"

    zap trash: [
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.electron.trilium-notes.sfl*",
      "~/Library/Application Support/trilium-data",
      "~/Library/Application Support/TriliumNext Notes",
      "~/Library/Preferences/com.electron.trilium-notes.plist",
      "~/Library/Preferences/com.electron.triliumnext-notes.plist",
      "~/Library/Saved Application State/com.electron.triliumnext-notes.savedState",
    ]
  end
  on_linux do
    on_arm do
      url "https://github.com/TriliumNext/Trilium/releases/download/v#{version}/TriliumNotes-v#{version}-linux-arm64.AppImage"
      app_image "TriliumNotes-v#{version}-linux-arm64.AppImage", target: "trilium-notes.AppImage"
    end
    on_intel do
      url "https://github.com/TriliumNext/Trilium/releases/download/v#{version}/TriliumNotes-v#{version}-linux-x64.AppImage"
      app_image "TriliumNotes-v#{version}-linux-x64.AppImage", target: "trilium-notes.AppImage"
    end

    zap trash: [
      "~/.cache/trilium-notes",
      "~/.config/trilium-notes",
    ]
  end

  name "TriliumNext Notes"
  desc "Hierarchical note taking application"
  homepage "https://triliumnext.github.io/Docs/"

  livecheck do
    url "https://github.com/TriliumNext/Trilium"
    strategy :github_latest
  end
end
