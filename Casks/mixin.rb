cask "mixin" do
  version "7.1.5"
  sha256 arm:          "2cd02d6376a503a71e178ccf45dc6cf2cf841a7900b1beaa8122f8fae9f63d49",
         intel:        "2cd02d6376a503a71e178ccf45dc6cf2cf841a7900b1beaa8122f8fae9f63d49",
         arm64_linux:  "99f1770e8c53bf0f603211aae8fdffe34401afd86652aaab8b4e23b35c6d8a6f",
         x86_64_linux: "35892fcae34dd63604bdb02a17d312d4e6ad56d894fbb7e7595a306bdc28c4fc"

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
