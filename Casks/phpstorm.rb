cask "phpstorm" do
  arch arm: "-aarch64"
  os macos: "dmg", linux: "tar.gz"

  version "2026.3.0.1,263.7307.352"
  sha256 arm:          "abc8e790281748c08e5fd8919bdcedd0cc27771d862747051b81bc0a1e6db279",
         intel:        "8dcb6f6a78cf0da0180f78280dc7dc6150d13d601d04b4721437438a1a9e9aa8",
         arm64_linux:  "6ec78ff0af5ee053508e3b2af5473bfb397d09ff01c4a600f614d94225ccb14d",
         x86_64_linux: "0522ec67587c289142c08c5130af4041ace6524cc3ed81c3133ff84010710547"

  on_macos do
    depends_on macos: :monterey

    app "PhpStorm.app"
    command_wrapper "phpstorm",
                    executable: "#{appdir}/PhpStorm.app/Contents/MacOS/phpstorm"

    uninstall launchctl: "application.com.jetbrains.app.daemon.*",
              quit:      "com.jetbrains.PhpStorm"

    zap trash: [
      "~/Library/Application Support/JetBrains/consentOptions",
      "~/Library/Application Support/JetBrains/PhpStorm#{version.major_minor}",
      "~/Library/Caches/JetBrains/PhpStorm#{version.major_minor}",
      "~/Library/Logs/JetBrains/PhpStorm#{version.major_minor}",
      "~/Library/Preferences/com.jetbrains.PhpStorm.plist",
      "~/Library/Preferences/jetbrains.jetprofile.asset.plist",
    ]
  end
  on_linux do
    binary "PhpStorm-#{version.csv.second}/bin/phpstorm"
    artifact "PhpStorm-#{version.csv.second}/bin/phpstorm.svg",
             target: "~/.local/share/icons/hicolor/scalable/apps/phpstorm.svg"

    postflight_steps do
      mkdir_p ".local/share/applications", base: :home
      write_file ".local/share/applications/phpstorm.desktop", <<~EOS, base: :home
        [Desktop Entry]
        Version=1.0
        Type=Application
        Name=PhpStorm
        Comment=PHP IDE by JetBrains
        Exec={{HOMEBREW_PREFIX}}/bin/phpstorm %u
        Icon=phpstorm
        Terminal=false
        Categories=Development;IDE;
        StartupWMClass=jetbrains-phpstorm
      EOS
    end

    uninstall_postflight_steps do
      remove ".local/share/applications/phpstorm.desktop", base: :home
    end

    zap trash: [
      "~/.cache/JetBrains/PhpStorm#{version.major_minor}",
      "~/.config/JetBrains/PhpStorm#{version.major_minor}",
      "~/.local/share/JetBrains/PhpStorm#{version.major_minor}",
    ]
  end

  url "https://download.jetbrains.com/webide/PhpStorm-#{version.csv.first}#{arch}.#{os}"
  name "JetBrains PhpStorm"
  desc "PHP IDE by JetBrains"
  homepage "https://www.jetbrains.com/phpstorm/"

  livecheck do
    url "https://data.services.jetbrains.com/products/releases?code=PS&latest=true&type=release"
    strategy :json do |json|
      json["PS"]&.map do |release|
        version = release["version"]
        build = release["build"]
        next if version.blank? || build.blank?

        "#{version},#{build}"
      end
    end
  end

  auto_updates true
end
