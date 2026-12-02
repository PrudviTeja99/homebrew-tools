cask "maa" do
  version "6.23.2"
  sha256 arm:          "c4d8875d7505329ba6d7d8c0f61fa6b273ac6dae1fbbebebd9b0582d9d393476",
         intel:        "c4d8875d7505329ba6d7d8c0f61fa6b273ac6dae1fbbebebd9b0582d9d393476",
         arm64_linux:  "77e46583100911493ad132c6b891af9f1111a7961b1b4dad964f583b13608dfe",
         x86_64_linux: "bcc8558597316e0f46a52326e66520122791262a8c403ba172afa17a878f233f"

  on_macos do
    url "https://github.com/MaaAssistantArknights/MaaAssistantArknights/releases/download/v#{version}/MAA-v#{version}-macos-universal.dmg"

    depends_on macos: :sonoma

    app "MAA.app"

    zap :not_required
  end
  on_linux do
    on_arm do
      url "https://github.com/MaaAssistantArknights/MaaAssistantArknights/releases/download/v#{version}/MAA-v#{version}-linux-aarch64.AppImage"
      app_image "MAA-v6.23.3-linux-aarch64.AppImage", target: "maa.AppImage"
    end
    on_intel do
      url "https://github.com/MaaAssistantArknights/MaaAssistantArknights/releases/download/v#{version}/MAA-v#{version}-linux-x86_64.AppImage"
      app_image "MAA-v6.23.3-linux-x86_64.AppImage", target: "maa.AppImage"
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
