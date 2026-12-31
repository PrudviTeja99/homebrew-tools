cask "karing" do
  version "1.2.29.3212"
  sha256 arm:          "eae5b13a9695645dc906f0392eaa4b20c7d6370686e3ac746f63557127bdc97b",
         intel:        "eae5b13a9695645dc906f0392eaa4b20c7d6370686e3ac746f63557127bdc97b",
         x86_64_linux: "cf00d5992a679d86b42f83948be6de9250fefda05dc9e06bce49160d5a810b10"

  on_macos do
    url "https://github.com/KaringX/karing/releases/download/v#{version}/karing_#{version}_macos_universal.dmg"

    depends_on macos: :ventura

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
