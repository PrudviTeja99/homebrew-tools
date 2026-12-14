cask "maa" do
  version "6.23.4"
  sha256 arm:          "6b48e1ef54b4c831d02889f62d8da95d856a43bbe5db58c243a607021b9df57a",
         intel:        "6b48e1ef54b4c831d02889f62d8da95d856a43bbe5db58c243a607021b9df57a",
         arm64_linux:  "4b5c003bd7c2dd064f6c521db62c8c1d868ad8b346b4dfd028555d2d96d45f32",
         x86_64_linux: "08512a954f4407c9f52a803fe10f4d97aab815121fad56b8e1a8f73fcd33589e"

  on_macos do
    url "https://github.com/MaaAssistantArknights/MaaAssistantArknights/releases/download/v#{version}/MAA-v#{version}-macos-universal.dmg"

    depends_on macos: :sonoma

    app "MAA.app"

    zap :not_required
  end
  on_linux do
    on_arm do
      url "https://github.com/MaaAssistantArknights/MaaAssistantArknights/releases/download/v#{version}/MAA-v#{version}-linux-aarch64.AppImage"
      app_image "MAA-v#{version}-linux-aarch64.AppImage", target: "maa.AppImage"
    end
    on_intel do
      url "https://github.com/MaaAssistantArknights/MaaAssistantArknights/releases/download/v#{version}/MAA-v#{version}-linux-x86_64.AppImage"
      app_image "MAA-v#{version}-linux-x86_64.AppImage", target: "maa.AppImage"
    end

    zap trash: [
      "~/.cache/maa",
      "~/.config/maa",
    ]
  end

  name "MAA"
  desc "One-click tool for the daily tasks of Arknights"
  homepage "https://github.com/MaaAssistantArknights/MaaAssistantArknights"

  livecheck do
    url "https://github.com/MaaAssistantArknights/MaaAssistantArknights"
    strategy :github_latest
  end

  auto_updates true
end
