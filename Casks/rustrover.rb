cask "rustrover" do
  arch arm: "-aarch64"
  os macos: "dmg", linux: "tar.gz"

  version "2026.3.3,263.9005.96"
  sha256 arm:          "2de099f0ab085ae9ce0306f690fabd6625cbac5f0b6c14e945969634e297febc",
         intel:        "a2f894bdc3e6e0df45dafbe9e8afd03cb3077c5c099ab9b4de436d4fb5c001d6",
         arm64_linux:  "981376a0ee55fa28a57acb15682371ddb1b4d443ad7571262cca752352396c17",
         x86_64_linux: "58d2f7339fcdf15d5a3fe46419364aadf7812e951a7b8822cca047b36efc0792"

  on_macos do
    app "RustRover.app"
    command_wrapper "rustrover",
                    executable: "#{appdir}/RustRover.app/Contents/MacOS/rustrover"

    uninstall launchctl: "application.com.jetbrains.app.daemon.*",
              quit:      "com.jetbrains.rustrover"

    zap trash: [
      "~/Library/Application Support/JetBrains/RustRover#{version.major_minor}",
      "~/Library/Caches/JetBrains/RustRover#{version.major_minor}",
      "~/Library/Logs/JetBrains/RustRover#{version.major_minor}",
      "~/Library/Preferences/com.jetbrains.rustrover.plist",
      "~/Library/Saved Application State/com.jetbrains.rustrover.savedState",
    ]
  end
  on_linux do
    binary "RustRover-#{version.csv.first}/bin/rustrover"
    artifact "RustRover-#{version.csv.first}/bin/rustrover.svg",
             target: "~/.local/share/icons/hicolor/scalable/apps/rustrover.svg"

    postflight_steps do
      mkdir_p ".local/share/applications", base: :home
      write_file ".local/share/applications/rustrover.desktop", <<~EOS, base: :home
        [Desktop Entry]
        Version=1.0
        Type=Application
        Name=RustRover
        Comment=Rust IDE
        Exec={{HOMEBREW_PREFIX}}/bin/rustrover %u
        Icon=rustrover
        Terminal=false
        Categories=Development;IDE;
        StartupWMClass=jetbrains-rustrover
      EOS
    end

    uninstall_postflight_steps do
      remove ".local/share/applications/rustrover.desktop", base: :home
    end

    zap trash: [
      "~/.cache/JetBrains/RustRover#{version.major_minor}",
      "~/.config/JetBrains/RustRover#{version.major_minor}",
      "~/.local/share/JetBrains/RustRover#{version.major_minor}",
    ]
  end

  url "https://download.jetbrains.com/rustrover/RustRover-#{version.csv.first}#{arch}.#{os}"
  name "RustRover"
  desc "Rust IDE"
  homepage "https://www.jetbrains.com/rust/"

  livecheck do
    url "https://data.services.jetbrains.com/products/releases?code=RR&latest=true&type=release"
    strategy :json do |json|
      json["RR"]&.map do |release|
        version = release["version"]
        build = release["build"]
        next if version.blank? || build.blank?

        "#{version},#{build}"
      end
    end
  end

  auto_updates true
end
