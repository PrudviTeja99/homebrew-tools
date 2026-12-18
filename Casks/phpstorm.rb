cask "phpstorm" do
  arch arm: "-aarch64"
  os macos: "dmg", linux: "tar.gz"

  version "2026.3.2,263.9005.83"
  sha256 arm:          "706768068baf2e13dfc75a74408a0548734c5305a402a978e08745dfb3f6133c",
         intel:        "3d3ba5f38452d2cee1ee2f18d089591e124661e385873ef333c04d1c78e45c1b",
         arm64_linux:  "af624201dc3a59b38e9e243bb8755c0d5f2d270fda8df72196ff22de590733db",
         x86_64_linux: "d6ef646c13feda6291f8e10dc4fd9126951c1a661063191bc66cf18913cfa3ed"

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
