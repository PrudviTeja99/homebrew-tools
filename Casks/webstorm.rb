cask "webstorm" do
  arch arm: "-aarch64"
  os macos: "dmg", linux: "tar.gz"

  version "2026.3.2,263.9005.87"
  sha256 arm:          "93a2fc5762bbcdac839e83ef9bd5fd7d7a21d3ee203dccea6576509c6bbdbcb2",
         intel:        "9cab206b8eb91b68637d881dc4163db117d291e31aec3411b0ee19c48a022031",
         arm64_linux:  "87d36b7a1af0eb32f27a2e5145ce22a5c97a9c379cffd1326ed56e55d2a25997",
         x86_64_linux: "3ae3dd587adba8f1c40f234dec92c6014648ad5b6fda2edbbaf83b653e2c7e99"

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
