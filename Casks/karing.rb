cask "karing" do
  version "1.2.26.2934"
  sha256 arm:          "eade8421f83695ce440709fb07a477995fa64ff0608e6180d6e4cca1bf7bc79e",
         intel:        "eade8421f83695ce440709fb07a477995fa64ff0608e6180d6e4cca1bf7bc79e",
         x86_64_linux: "f7202cbd77de6a8e9cda77ae194f158e8e8426262513581cb0cfef785ecc5f37"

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
