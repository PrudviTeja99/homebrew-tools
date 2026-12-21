cask "dbeaver-community" do
  arch arm: "aarch64", intel: "x86_64"

  version "26.3.1"
  sha256 arm:          "e05a8c547893919976edf3b0db167d7d977befbf9af9a352cdb24ba4721e5552",
         intel:        "8f0b31d62b63ab481957ee129463b922e45e817effad256722a4a26aec0c24eb",
         arm64_linux:  "245634213d6278d4acd2f39a46b713a82171d42393cbbc35bc9a6ebc52f612ca",
         x86_64_linux: "3de6a4d26b847809701ba2c78bffb2691716b4ae73e8b59d9ad401462e465899"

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
      inreplace "dbeaver/dbeaver-ce.desktop",
                "Exec=env NO_AT_BRIDGE=1 /usr/share/dbeaver-ce/dbeaver %U",
                "Exec={{HOMEBREW_PREFIX}}/bin/dbeaver %U"
      inreplace "dbeaver/dbeaver-ce.desktop",
                "Icon=/usr/share/dbeaver-ce/dbeaver.png",
                "Icon=dbeaver"
      inreplace "dbeaver/dbeaver-ce.desktop",
                "Path=/usr/share/dbeaver-ce/",
                ""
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
