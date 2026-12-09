cask "webstorm" do
  arch arm: "-aarch64"
  os macos: "dmg", linux: "tar.gz"

  version "2026.3.1,263.8311.213"
  sha256 arm:          "94343ebd17e301099b3d3e8f6705eb2e482da955629055194c509d12177a817a",
         intel:        "6ef32f8b1c353006b69796340e283d04bea3e842163c742974e9e3a32f9bee26",
         arm64_linux:  "3916f4bfc9b5491421f883ec5bf6451b1ca8da7ef563a8b812ffb70a6b667615",
         x86_64_linux: "5e71f928b8606196569fa94388dccc5e8b8ac0b61b534473b8ce17ef775e5db1"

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
