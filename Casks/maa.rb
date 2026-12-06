cask "maa" do
  version "6.23.3"
  sha256 arm:          "bb4236495a0a9ac3de9590b629346b83c04d66a36f56743b8c972a089c21b688",
         intel:        "bb4236495a0a9ac3de9590b629346b83c04d66a36f56743b8c972a089c21b688",
         arm64_linux:  "3ddc4719566e359f00096609dbdb4b2b9c882d382017734f61975b919d1e0e2f",
         x86_64_linux: "c33012ac39a3ec3b2c9bb294f5c1d89bd11b8581a5ce4bc0556aa597716866d2"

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
