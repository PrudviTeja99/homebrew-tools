cask "trilium-notes" do
  version "0.109.0"
  sha256 arm:          "5e5bb8cdef6b8f129f2c444d4545983ee071fe95c7c0d20054636a3dc8202e39",
         intel:        "edc79309e009b636937f79578a26634e97fe5b8414e0995573005ad14836ac9c",
         arm64_linux:  "8297001ad48fbfee7d0887a432392418e57ab86f9f8fee9bbe106ab768af344b",
         x86_64_linux: "3714481cfbaf441ed8c1f1c5f40c2a5db4bc8fc0df791a9e8576d675657b9764"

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
