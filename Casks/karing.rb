cask "karing" do
  version "1.2.27.3013"
  sha256 arm:          "e764a3d409e1499d56a993b3e3adc85db11b51c741fb128a81b37866843b0df2",
         intel:        "e764a3d409e1499d56a993b3e3adc85db11b51c741fb128a81b37866843b0df2",
         x86_64_linux: "561e24a990e5b85af4290fd27f4c14c8762966f86ea1680e55b924e4bad7857c"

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
