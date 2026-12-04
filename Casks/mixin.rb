cask "mixin" do
  version "7.1.3"
  sha256 arm:          "10eea32e129e9f475d60c9447d58482954ef734ad0ad4732f9a3b6e437fe8b4d",
         intel:        "10eea32e129e9f475d60c9447d58482954ef734ad0ad4732f9a3b6e437fe8b4d",
         arm64_linux:  "49097e2cf0238c19e0751a97acaa403d50c58cbac1daa1793fdd76cfea831fb2",
         x86_64_linux: "0f6ab211146e362914c32ad737a507cae82c50d7de74ea48ccef7c722a3718da"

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
