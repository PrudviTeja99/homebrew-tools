cask "mixin" do
  version "7.1.6"
  sha256 arm:          "35ea1327f39f1452c5ee919d747db3a6948f90130bdb86ff174cce33a261bfba",
         intel:        "35ea1327f39f1452c5ee919d747db3a6948f90130bdb86ff174cce33a261bfba",
         arm64_linux:  "7b1fa7f57e10dc0721babbb489c7cc96a430e03de5d6a5f321154260602c6027",
         x86_64_linux: "9454e8eedd4529556a96b743fff59ac11622c6643c7e55e5bb5e27e8e47b4c44"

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
