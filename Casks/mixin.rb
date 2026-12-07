cask "mixin" do
  version "7.1.4"
  sha256 arm:          "d844bd70b8242aea0bf26d6b03d996a124994b46daeb6ddfbd5562674d89a06f",
         intel:        "d844bd70b8242aea0bf26d6b03d996a124994b46daeb6ddfbd5562674d89a06f",
         arm64_linux:  "aa5debaecab05493432a7058dc7489752eb75e0ed3b8d4e2a7660b01c60cde42",
         x86_64_linux: "24eb7eadbd61af305691bd0fa80578e0938b178d601fbde35dfed8722aff2793"

  on_macos do
    url "https://github.com/MixinNetwork/flutter-app/releases/download/v#{version}/mixin-#{version}.dmg"

    depends_on macos: :monterey

    app "Mixin.app"

    zap :not_required
  end
  on_linux do
    on_arm do
      url "https://github.com/MixinNetwork/flutter-app/releases/download/v#{version}/mixin_desktop_linux_arm64.AppImage"
      app_image "mixin_desktop_linux_arm64.AppImage", target: "mixin.AppImage"
    end
    on_intel do
      url "https://github.com/MixinNetwork/flutter-app/releases/download/v#{version}/mixin_desktop_linux_amd64.AppImage"
      app_image "mixin_desktop_linux_amd64.AppImage", target: "mixin.AppImage"
    end

    zap trash: [
      "~/.cache/mixin",
      "~/.config/mixin",
    ]
  end

  name "Mixin Messenger Desktop"
  desc "Cryptocurrency wallet"
  homepage "https://messenger.mixin.one/"

  livecheck do
    url "https://github.com/MixinNetwork/flutter-app"
    strategy :github_latest
  end

  auto_updates true
end
