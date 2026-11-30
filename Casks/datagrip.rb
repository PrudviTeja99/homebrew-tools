cask "datagrip" do
  arch arm: "-aarch64"
  os macos: "dmg", linux: "tar.gz"

  version "2026.3.0.1,263.7307.336"
  sha256 arm:          "a607bf625b54ba6846abdc3b5021a738310707bb1aca4d95e6af1857ef0d02f8",
         intel:        "5a0dad8c158013c070abf1ee668689ff5d29e0d5d4fdb03206ecb2d2d808495c",
         arm64_linux:  "82b8f067e96e607f90189bc06895901a41956d44fc50dc02d9994c4f284eb4a7",
         x86_64_linux: "58b6a60b791f4e59bb27ec92ed4b09815a72c54862a456749b9633ae687957b7"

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
