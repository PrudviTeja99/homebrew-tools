cask "jbrowse" do
  version "4.3.1"
  sha256 arm:          "602e748bf3cf8ecf40448e078183e7d8aa356888318d34d3d9fb6c6bc73b5a35",
         intel:        "602e748bf3cf8ecf40448e078183e7d8aa356888318d34d3d9fb6c6bc73b5a35",
         x86_64_linux: "30474f0b8f7ccc9a72eb584fc25122fb9ffe64dcc5f1d9dd72af87e659eecf3b"

  on_macos do
    url "https://github.com/GMOD/jbrowse-components/releases/download/v#{version}/jbrowse-desktop-v#{version}-mac.dmg"

    depends_on macos: :monterey

    app "JBrowse 2.app"

    zap :not_required
  end
  on_linux do
    url "https://github.com/GMOD/jbrowse-components/releases/download/v#{version}/jbrowse-desktop-v#{version}-linux.AppImage"

    depends_on arch: :x86_64

    app_image "jbrowse-desktop-v#{version}-linux.AppImage", target: "jbrowse.AppImage"

    zap trash: [
      "~/.cache/jbrowse",
      "~/.config/jbrowse",
    ]
  end

  name "JBrowse"
  desc "Genome browser"
  homepage "https://jbrowse.org/"

  livecheck do
    url "https://github.com/GMOD/jbrowse-components"
    strategy :github_latest
  end
end
