cask "rustrover" do
  arch arm: "-aarch64"
  os macos: "dmg", linux: "tar.gz"

  version "2026.3.2,263.8311.220"
  sha256 arm:          "00004e44eb6e18888c75a05698a1c91bf4b67505687aaa9475634b05d6228b1c",
         intel:        "cefac5046ddbc66c62640d7c65bd870966a12d89df74d0427ffb54dd45451235",
         arm64_linux:  "e403338f6d9d0f4408479bd1837af7947b18a8c0e1f6a06d0db45204f6a9f13a",
         x86_64_linux: "6ad687d620a489a6a7cded70f035811896796028e035a0559c23e730e9e1280c"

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
