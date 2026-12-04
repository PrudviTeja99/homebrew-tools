cask "phpstorm" do
  arch arm: "-aarch64"
  os macos: "dmg", linux: "tar.gz"

  version "2026.3.1,263.8311.189"
  sha256 arm:          "f3a57b6fc83ee85a5c8a4b81282f0b7ff530fd9b7275ecd7a583b5060e37cc4f",
         intel:        "e038f9fd4c9943d746d9e5d4c11be6ceef6c0b724c91ecf91ae54eabd9aeb92c",
         arm64_linux:  "54ccc28d2b4f9e0eac375a9e29ddb009cff117b49132adba8808ba1d3e10dcf0",
         x86_64_linux: "4529210ca070c3f6c94a58a3a922b5c41aad7f0e85e4a1a5fb9c5bb580a7b570"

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
