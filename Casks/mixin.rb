cask "mixin" do
  version "7.1.2"
  sha256 arm:          "57304ea20b4adc51e5afd25d850d6adc08cf40bf4d8a6e9b749673d9ef5a6d42",
         intel:        "57304ea20b4adc51e5afd25d850d6adc08cf40bf4d8a6e9b749673d9ef5a6d42",
         arm64_linux:  "33edc3e872151adbb4a4700417dce38b62cb0abfaed77cbda9703863520fe61d",
         x86_64_linux: "d01a9bae91c9d9c802cb0038715cbcdc876c57b808341d569425f1942032a8dd"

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
