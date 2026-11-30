cask "rustrover" do
  arch arm: "-aarch64"
  os macos: "dmg", linux: "tar.gz"

  version "2026.3.1.1,263.7307.349"
  sha256 arm:          "be0dd18264f271e94f7f2c8d5ca262fb6f87c70db53eb4082852cb503fd2cea3",
         intel:        "7a4c7916bd9db7de79c572f1b03b73539a45ac694bb7332085c6616be3074196",
         arm64_linux:  "7ad87ac25a4ac9f41e6d2ab34e08d4096bd69ad5125d5ecd05e67229060e0fdc",
         x86_64_linux: "fdc47941292bcda56ff6e1f165ae1f8bab70b3e34803d3a0e9ab144a15216ad6"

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
