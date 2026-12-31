cask "maa" do
  version "6.24.0"
  sha256 arm:          "bc5d605594a037968795186ea52968c238d3943b914d2fd86f1de70bb7cab0aa",
         intel:        "bc5d605594a037968795186ea52968c238d3943b914d2fd86f1de70bb7cab0aa",
         arm64_linux:  "00d9dfbe848fa58bd0d3c14696253316f269b4524ae56c9d5d57d2831189684d",
         x86_64_linux: "93d25521636567fe3042f88dd765fca0ba090d9c0da068f7b75d3d2b2e173187"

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
