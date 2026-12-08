cask "pycharm" do
  arch arm: "-aarch64"

  version "2026.3.1,263.8311.194"
  sha256 arm:          "529743d6577e3a5b687f16c1251c17c955796283c1240c60a01b6cbbb4a75925",
         intel:        "0603eb3c360830b81b9e801206799b3da25cbb0f95fadd1b75835252b76c8a1a",
         arm64_linux:  "16ebb055a0d1bb3a93f4af187e16c04bda2d67a12a3ce5942e887b17dd42d58c",
         x86_64_linux: "7f752e01cb46f2d62849379ba297b59254defd13ed092ba038e30696c10a6fc4"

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
