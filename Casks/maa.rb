cask "maa" do
  version "6.23.5"
  sha256 arm:          "a3c236f042f4359fabac07726b86825772bae288ca8a760dbe82e0cb9d576f02",
         intel:        "a3c236f042f4359fabac07726b86825772bae288ca8a760dbe82e0cb9d576f02",
         arm64_linux:  "4895729046243ee4fee4f438433ddbb7f1ca378882749b13fe4ef5ce3876d18f",
         x86_64_linux: "a63ee96a95e2cd18db1e30a50a6caee5eba0f6d6d8166c56f5fead2b9a128bd2"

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
