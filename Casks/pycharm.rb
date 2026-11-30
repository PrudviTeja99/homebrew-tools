cask "pycharm" do
  arch arm: "-aarch64"

  version "2026.3.0.2,263.7307.351"
  sha256 arm:          "0c7f310214c1c96293c155306209db80341f68cce3cfe638128aa0488783e7d0",
         intel:        "dc8de1d0a8228f7cf018243f85f0971c83b473cb186305eb198c1106e15d6888",
         arm64_linux:  "31caa6852dd981befe9d44e387150849578e876183d46ac3eb92576d4b5aac98",
         x86_64_linux: "83f64231ac3032a4526a810aead197e87976e09558471bf9c940a1b8a6bab4bc"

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
