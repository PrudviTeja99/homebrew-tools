cask "pycharm" do
  arch arm: "-aarch64"

  version "2026.3.2,263.9005.85"
  sha256 arm:          "8c024cd408c37b6d2921547165e92c734c961dc4938599383791e3b8d6497319",
         intel:        "90cf3693ca141993798b729bd5dca319744654dfcda29951a2615ac35c928549",
         arm64_linux:  "11a6e0384b382345781e6c8c8b014635e55b8f573eb3882e25516456002f9618",
         x86_64_linux: "966ab369e6426ec9e25c05586b3e85e306ee0281bf9e3b842fecd1a261594ffb"

  on_macos do
    url "https://download.jetbrains.com/python/pycharm-professional-#{version.csv.first}#{arch}.dmg"

    app "PyCharm.app"
    command_wrapper "pycharm",
                    executable: "#{appdir}/PyCharm.app/Contents/MacOS/pycharm"

    uninstall launchctl: "application.com.jetbrains.app.daemon.*",
              quit:      "com.jetbrains.pycharm"

    zap trash: [
      "~/Library/Application Support/JetBrains/PyCharm#{version.major_minor}",
      "~/Library/Application Support/PyCharm#{version.major_minor}",
      "~/Library/Caches/JetBrains/PyCharm#{version.major_minor}",
      "~/Library/Logs/JetBrains/PyCharm#{version.major_minor}",
      "~/Library/Preferences/com.jetbrains.pycharm.plist",
      "~/Library/Preferences/jetbrains.pc.*.plist",
      "~/Library/Preferences/jetbrains.py.*.plist",
      "~/Library/Preferences/jetbrains.pycharm.*.plist",
      "~/Library/Preferences/PyCharm#{version.major_minor}",
      "~/Library/Saved Application State/com.jetbrains.pycharm.savedState",
    ]
  end
  on_linux do
    url "https://download.jetbrains.com/python/pycharm-#{version.csv.first}#{arch}.tar.gz"

    binary "pycharm-#{version.csv.first}/bin/pycharm"
    artifact "pycharm-#{version.csv.first}/bin/pycharm.svg",
             target: "~/.local/share/icons/hicolor/scalable/apps/pycharm.svg"

    postflight_steps do
      mkdir_p ".local/share/applications", base: :home
      write_file ".local/share/applications/pycharm.desktop", <<~EOS, base: :home
        [Desktop Entry]
        Version=1.0
        Type=Application
        Name=PyCharm
        Comment=IDE for professional Python development
        Exec={{HOMEBREW_PREFIX}}/bin/pycharm %u
        Icon=pycharm
        Terminal=false
        Categories=Development;IDE;
        StartupWMClass=jetbrains-pycharm
      EOS
    end

    uninstall_postflight_steps do
      remove ".local/share/applications/pycharm.desktop", base: :home
    end

    zap trash: [
      "~/.cache/JetBrains/PyCharm#{version.major_minor}",
      "~/.config/JetBrains/PyCharm#{version.major_minor}",
      "~/.local/share/JetBrains/PyCharm#{version.major_minor}",
    ]
  end

  name "PyCharm"
  name "PyCharm Professional"
  desc "IDE for professional Python development"
  homepage "https://www.jetbrains.com/pycharm/"

  livecheck do
    url "https://data.services.jetbrains.com/products/releases?code=PCP&latest=true&type=release"
    strategy :json do |json|
      json["PCP"]&.map do |release|
        version = release["version"]
        build = release["build"]
        next if version.blank? || build.blank?

        "#{version},#{build}"
      end
    end
  end

  auto_updates true
end
