cask "dbeaver-community" do
  arch arm: "aarch64", intel: "x86_64"

  version "26.2.5"
  sha256 arm:          "2d739a95bbc3bb2f9fada4863a9f11904b94ebb34673999915809f788e849d73",
         intel:        "760cbc064685536e0249fb18bb7568be624b6a2737d394c2b3b8a6aacfd9464c",
         arm64_linux:  "75b2fc11732ccb1a6cf8666e749567774df0b922f9c08b5a28313160280c715a",
         x86_64_linux: "0d310629cecf6619966940844c629fa99f0391673655cc3124bb6a227ba92397"

  on_macos do
    url "https://dbeaver.io/files/#{version}/dbeaver-ce-#{version}-macos-#{arch}.dmg"

    depends_on macos: :monterey

    app "DBeaver.app"
    binary "#{appdir}/DBeaver.app/Contents/MacOS/dbeaver"

    uninstall signal: ["TERM", "org.jkiss.dbeaver.core.product"]

    zap trash: [
      "~/Library/Caches/org.jkiss.dbeaver.core.product",
      "~/Library/DBeaverData",
      "~/Library/HTTPStorages/org.jkiss.dbeaver.core.product",
      "~/Library/Preferences/org.jkiss.dbeaver.core.product.plist",
      "~/Library/Saved Application State/org.jkiss.dbeaver.core.product.savedState",
    ]
  end
  on_linux do
    url "https://github.com/dbeaver/dbeaver/releases/download/#{version}/dbeaver-ce-#{version}-linux-#{arch}.tar.gz"

    binary "dbeaver/dbeaver"
    artifact "dbeaver/dbeaver.png",
             target: "~/.local/share/icons/hicolor/256x256/apps/dbeaver.png"
    artifact "dbeaver/dbeaver-ce.desktop",
             target: "~/.local/share/applications/dbeaver-ce.desktop"

    preflight_steps do
      inreplace "~/.local/share/applications/dbeaver-ce.desktop",
                "Exec=env NO_AT_BRIDGE=1 /usr/share/dbeaver-ce/dbeaver %U",
                "Exec={{HOMEBREW_PREFIX}}/bin/dbeaver %U"
      inreplace "~/.local/share/applications/dbeaver-ce.desktop",
                "Icon=/usr/share/dbeaver-ce/dbeaver.png",
                "Icon=dbeaver"
      inreplace "~/.local/share/applications/dbeaver-ce.desktop",
                "Path=/usr/share/dbeaver-ce/",
                ""
    end

    uninstall_postflight_steps do
      remove ".local/share/applications/dbeaver-ce.desktop", base: :home
      remove ".local/share/icons/hicolor/256x256/apps/dbeaver.png", base: :home
    end

    zap trash: "~/.local/share/DBeaverData"
  end

  name "DBeaver Community Edition"
  desc "Universal database tool and SQL client"
  homepage "https://dbeaver.io/"

  livecheck do
    url "https://dbeaver.io/product/dbeaver-ce-version.xml"
    strategy :xml do |xml|
      xml.elements["//version/number"]&.text&.strip
    end
  end

  auto_updates true
end
