cask "textus" do
  version "1.5.0"
  sha256 arm:          "be11a846e59c3190bb5831d7c01a001e6cd67c14e20ef634e65d7798feb99cbb",
         intel:        "2eb340019d69420deee5cb76c167ff3b93f2fd96df47ccbed430d7510c1d0002",
         arm64_linux:  "c991970667fa7526f70c672be662ec9d3c7776ac309002f80bea30120d37b46c",
         x86_64_linux: "910ebb05681e85957495d5fc1bb18c502cd009fc0d098f0a570ce45e073d8ca0"

  on_macos do
    arch arm: "aarch64", intel: "x64"

    url "https://github.com/CatVinci-Studio/Textus/releases/download/v#{version}/Textus_#{version}_#{arch}.dmg"

    app "Textus.app"

    zap :not_required
  end
  on_linux do
    on_arm do
      url "https://github.com/CatVinci-Studio/Textus/releases/download/v#{version}/Textus_#{version}_aarch64.AppImage"
      app_image "Textus_#{version}_aarch64.AppImage", target: "textus.AppImage"
    end
    on_intel do
      url "https://github.com/CatVinci-Studio/Textus/releases/download/v#{version}/Textus_#{version}_amd64.AppImage"
      app_image "Textus_#{version}_amd64.AppImage", target: "textus.AppImage"
    end

    zap trash: [
      "~/.cache/textus",
      "~/.config/textus",
    ]
  end

  name "Textus"
  desc "Writing environment for Markdown with AI writing tools"
  homepage "https://textus.md/"

  livecheck do
    url "https://github.com/CatVinci-Studio/Textus"
    strategy :github_latest
  end

  auto_updates true
end
