cask "karing" do
  version "1.2.28.3100"
  sha256 arm:          "e0bad2e10f43fdcbf79f31a5a5a9eceff50b499cf4af9730e563832bf99e58d4",
         intel:        "e0bad2e10f43fdcbf79f31a5a5a9eceff50b499cf4af9730e563832bf99e58d4",
         x86_64_linux: "e3057a9a5a74a6297619acb399da270ab6c5a1d9d59f1b002e58f4b5eef4ca8f"

  on_macos do
    url "https://github.com/KaringX/karing/releases/download/v#{version}/karing_#{version}_macos_universal.dmg"

    depends_on macos: :monterey

    app "Karing.app"

    zap :not_required
  end
  on_linux do
    url "https://github.com/KaringX/karing/releases/download/v#{version}/karing_#{version}_linux_amd64.AppImage"

    depends_on arch: :x86_64

    app_image "karing_#{version}_linux_amd64.AppImage", target: "karing.AppImage"

    zap trash: [
      "~/.cache/karing",
      "~/.config/karing",
    ]
  end

  name "Karing"
  desc "Proxy utility"
  homepage "https://karing.app/"

  livecheck do
    url "https://github.com/KaringX/karing"
    strategy :github_latest
  end
end
