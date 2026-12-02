cask "jbrowse" do
  version "4.3.0"
  sha256 arm:          "92174e68abf9bc088983c2c32f3d76921a56938436476fc46441b3b694d7b6d2",
         intel:        "92174e68abf9bc088983c2c32f3d76921a56938436476fc46441b3b694d7b6d2",
         x86_64_linux: "f1dfe71767bdd812d8ce5c3b31f2e89fe756667c27a081422f2fa04c6035135e"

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
