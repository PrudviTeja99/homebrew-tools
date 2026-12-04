cask "datagrip" do
  arch arm: "-aarch64"
  os macos: "dmg", linux: "tar.gz"

  version "2026.3.1,263.8311.197"
  sha256 arm:          "7daf495068c745d423df5f55da69ed8b19734d7ea9b6b32e4b4b51b8e785fc53",
         intel:        "082f2558f831ec18af5f9eb7d9c0eb9aca04312402df5dc84fe14207e423e95d",
         arm64_linux:  "d1166703a8b0adbf518a4244c1303f13e662e6dcb721b6c4317763d61b49552c",
         x86_64_linux: "84ec5c6425f6e860294f278c6409b0aad3abb190d1ab563b0c5a83b999983c27"

  on_macos do
    app "DataGrip.app"
    command_wrapper "datagrip",
                    executable: "#{appdir}/DataGrip.app/Contents/MacOS/datagrip"

    uninstall launchctl: "application.com.jetbrains.app.daemon.*",
              quit:      "com.jetbrains.datagrip"

    zap trash: [
      "~/Library/Application Support/JetBrains/DataGrip*",
      "~/Library/Caches/JetBrains/DataGrip*",
      "~/Library/Logs/JetBrains/DataGrip*",
      "~/Library/Preferences/com.jetbrains.datagrip.plist",
      "~/Library/Saved Application State/com.jetbrains.datagrip.savedState",
    ]
  end
  on_linux do
    binary "DataGrip-#{version.csv.first}/bin/datagrip"
    artifact "DataGrip-#{version.csv.first}/bin/datagrip.svg",
             target: "~/.local/share/icons/hicolor/scalable/apps/datagrip.svg"

    postflight_steps do
      mkdir_p ".local/share/applications", base: :home
      write_file ".local/share/applications/datagrip.desktop", <<~EOS, base: :home
        [Desktop Entry]
        Version=1.0
        Type=Application
        Name=DataGrip
        Comment=Databases and SQL IDE
        Exec={{HOMEBREW_PREFIX}}/bin/datagrip %u
        Icon=datagrip
        Terminal=false
        Categories=Development;IDE;
        StartupWMClass=jetbrains-datagrip
      EOS
    end

    uninstall_postflight_steps do
      remove ".local/share/applications/datagrip.desktop", base: :home
    end

    zap trash: [
      "~/.cache/JetBrains/DataGrip*",
      "~/.config/JetBrains/DataGrip*",
      "~/.local/share/JetBrains/DataGrip*",
    ]
  end

  url "https://download.jetbrains.com/datagrip/datagrip-#{version.csv.first}#{arch}.#{os}"
  name "DataGrip"
  desc "Databases and SQL IDE"
  homepage "https://www.jetbrains.com/datagrip/"

  livecheck do
    url "https://data.services.jetbrains.com/products/releases?code=DG&latest=true&type=release"
    strategy :json do |json|
      json["DG"]&.map do |release|
        version = release["version"]
        build = release["build"]
        next if version.blank? || build.blank?

        "#{version},#{build}"
      end
    end
  end

  auto_updates true
end
