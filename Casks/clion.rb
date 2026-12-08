cask "clion" do
  arch arm: "-aarch64"
  os macos: "dmg", linux: "tar.gz"

  version "2026.3.1,263.8311.200"
  sha256 arm:          "a693fb353911c37600dc3ade09982647b9092214c0be34540fd9cf357f1249a8",
         intel:        "63e6c7f9e4454691d601771cdd4be17ffe780e74e06ee7c24b0f3940a1da72ca",
         arm64_linux:  "ff3d2b0e555c0004534d1cb98869f39fe8f99dd4a9e01029bde6cb3fdabd6fe7",
         x86_64_linux: "bb85bf190632372e4f7ad9f4addd71d9c952b35d0c2e84231d3782f3bdbcd114"

  on_macos do
    depends_on macos: :monterey

    app "CLion.app"
    command_wrapper "clion",
                    executable: "#{appdir}/CLion.app/Contents/MacOS/clion"

    uninstall launchctl: "application.com.jetbrains.app.daemon.*",
              quit:      "com.jetbrains.CLion"

    zap trash: [
      "~/Library/Application Support/JetBrains/CLion#{version.major_minor}",
      "~/Library/Caches/JetBrains/CLion#{version.major_minor}",
      "~/Library/Logs/JetBrains/CLion#{version.major_minor}",
      "~/Library/Preferences/com.jetbrains.CLion.plist",
      "~/Library/Saved Application State/com.jetbrains.CLion.savedState",
    ]
  end
  on_linux do
    binary "clion-#{version.csv.first}/bin/clion"
    artifact "clion-#{version.csv.first}/bin/clion.svg",
             target: "~/.local/share/icons/hicolor/scalable/apps/clion.svg"

    postflight_steps do
      mkdir_p ".local/share/applications", base: :home
      write_file ".local/share/applications/clion.desktop", <<~EOS, base: :home
        [Desktop Entry]
        Version=1.0
        Type=Application
        Name=CLion
        Comment=C and C++ IDE
        Exec={{HOMEBREW_PREFIX}}/bin/clion %u
        Icon=clion
        Terminal=false
        Categories=Development;IDE;
        StartupWMClass=jetbrains-clion
      EOS
    end

    uninstall_postflight_steps do
      remove ".local/share/applications/clion.desktop", base: :home
    end

    zap trash: [
      "~/.cache/JetBrains/CLion#{version.major_minor}",
      "~/.config/JetBrains/CLion#{version.major_minor}",
      "~/.local/share/JetBrains/CLion#{version.major_minor}",
    ]
  end

  url "https://download.jetbrains.com/cpp/CLion-#{version.csv.first}#{arch}.#{os}"
  name "CLion"
  desc "C and C++ IDE"
  homepage "https://www.jetbrains.com/clion/"

  livecheck do
    url "https://data.services.jetbrains.com/products/releases?code=CL&latest=true&type=release"
    strategy :json do |json|
      json["CL"]&.map do |release|
        version = release["version"]
        build = release["build"]
        next if version.blank? || build.blank?

        "#{version},#{build}"
      end
    end
  end

  auto_updates true
end
