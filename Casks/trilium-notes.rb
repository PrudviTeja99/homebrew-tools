cask "trilium-notes" do
  version "0.109.1"
  sha256 arm:          "a364168b77f30e8f6a6a8e6178f3258bad96fba2d76e1414464ac145a2fcd3c9",
         intel:        "2756e109c07f15ce750f4b6dda2198598adae4496c5cd9296b5a18057f8746df",
         arm64_linux:  "59587b28763d95725a67213c74b18fecd212642de9af33567b8f5f3b86d0dc82",
         x86_64_linux: "6405408a657c2fa341f060c9cc66a8f7d573fb56b8095f19f5a7e5f164457918"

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
