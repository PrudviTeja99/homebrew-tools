cask "clion" do
  arch arm: "-aarch64"
  os macos: "dmg", linux: "tar.gz"

  version "2026.3.0.3,263.7307.368"
  sha256 arm:          "676c5cd7c9a8adf51023926ed5185f87fd96fa1bb4e21c2fca83df41b971a3d5",
         intel:        "36386bb335f71c85ff7cd264bd587cf5bf136e82852657948645d0d0f0bdb737",
         arm64_linux:  "7eed7c5055125d52280550fca782781c3e926f17a73a9e538d7646c8115633c2",
         x86_64_linux: "4696ca07cc0a833f26d4ddbce7ac8cfff023b744da7ba26b761449b85f7ff8cb"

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
