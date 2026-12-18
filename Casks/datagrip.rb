cask "datagrip" do
  arch arm: "-aarch64"
  os macos: "dmg", linux: "tar.gz"

  version "2026.3.2,263.9005.88"
  sha256 arm:          "9bda617e1162f734b9f5ecc5c60ea89014dcf9d261844f8c3a76ee6678320d02",
         intel:        "60d5c9db405a305516dfd1dd098617b163a7b9f3fc5cba8467e1a88134bb13f5",
         arm64_linux:  "2ca5d4942525dad33aad9dd9c463f38895b4cd62f23d3659f12fab8b4e249cf6",
         x86_64_linux: "05adb727a8e8fc0ed746c0e2991500bc32ef28d526a0501810ae84d8f23e993e"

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
