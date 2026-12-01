cask "dbeaver-community" do
  arch arm: "aarch64", intel: "x86_64"

  version "26.3.0"
  sha256 arm:          "039e17ab96283211c8a649da4612036f305fe51978c84e4f7bf171cc95ec7eda",
         intel:        "50482819bc13f917c248f415d63c0a9731e85bff05c5e10b48803ff9149dc5dc",
         arm64_linux:  "2141c907f7d43f402370ef7ac07fea8e88c7d05f8e533cb3e508a90d956c083f",
         x86_64_linux: "3d0653a4afbf0ffc7e7927ea793f1a59afb245c48702b5db757b83fd963a02d5"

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
