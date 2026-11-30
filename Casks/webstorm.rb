cask "webstorm" do
  arch arm: "-aarch64"
  os macos: "dmg", linux: "tar.gz"

  version "2026.3.0.1,263.7307.348"
  sha256 arm:          "eb2dd5712388dae74602d3c5725b4cb8d7f10187d010fc3e10f4b844255d316c",
         intel:        "f1e9383d79d66dddd5e64e154c85b9fed87ad3b370b18aafd90be2e6a53a34f4",
         arm64_linux:  "021fac7ad63b0944a987bad5e3ae4d8b9a082389c074daebe7fbd0f3f404860e",
         x86_64_linux: "ec066b78e09be654444bc16c0fea68607592aa616cceead23ef8ec17a0932f5d"

  on_macos do
    app "WebStorm.app"
    command_wrapper "webstorm",
                    executable: "#{appdir}/WebStorm.app/Contents/MacOS/webstorm"

    uninstall launchctl: "application.com.jetbrains.app.daemon.*",
              quit:      "com.jetbrains.WebStorm"

    zap trash: [
      "~/Library/Application Support/JetBrains/WebStorm#{version.major_minor}",
      "~/Library/Caches/com.apple.nsurlsessiond/Downloads/com.jetbrains.WebStorm",
      "~/Library/Caches/JetBrains/WebStorm#{version.major_minor}",
      "~/Library/Logs/JetBrains/WebStorm#{version.major_minor}",
      "~/Library/Preferences/com.jetbrains.WebStorm.plist",
      "~/Library/Preferences/jetbrains.webstorm.*.plist",
      "~/Library/Preferences/WebStorm#{version.major_minor}",
      "~/Library/Preferences/webstorm.plist",
      "~/Library/Saved Application State/com.jetbrains.WebStorm.savedState",
    ]
  end
  on_linux do
    binary "WebStorm-#{version.csv.second}/bin/webstorm"
    artifact "WebStorm-#{version.csv.second}/bin/webstorm.svg",
             target: "~/.local/share/icons/hicolor/scalable/apps/webstorm.svg"

    postflight_steps do
      mkdir_p ".local/share/applications", base: :home
      write_file ".local/share/applications/webstorm.desktop", <<~EOS, base: :home
        [Desktop Entry]
        Version=1.0
        Type=Application
        Name=WebStorm
        Comment=JavaScript IDE
        Exec={{HOMEBREW_PREFIX}}/bin/webstorm %u
        Icon=webstorm
        Terminal=false
        Categories=Development;IDE;
        StartupWMClass=jetbrains-webstorm
      EOS
    end

    uninstall_postflight_steps do
      remove ".local/share/applications/webstorm.desktop", base: :home
    end

    zap trash: [
      "~/.cache/JetBrains/WebStorm#{version.major_minor}",
      "~/.config/JetBrains/WebStorm#{version.major_minor}",
      "~/.local/share/JetBrains/WebStorm#{version.major_minor}",
    ]
  end

  url "https://download.jetbrains.com/webstorm/WebStorm-#{version.csv.first}#{arch}.#{os}"
  name "WebStorm"
  desc "JavaScript IDE"
  homepage "https://www.jetbrains.com/webstorm/"

  livecheck do
    url "https://data.services.jetbrains.com/products/releases?code=WS&latest=true&type=release"
    strategy :json do |json|
      json["WS"]&.map do |release|
        version = release["version"]
        build = release["build"]
        next if version.blank? || build.blank?

        "#{version},#{build}"
      end
    end
  end

  auto_updates true
end
