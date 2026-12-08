cask "goland" do
  arch arm: "-aarch64"
  os macos: "dmg", linux: "tar.gz"

  version "2026.3.1,263.8311.214"
  sha256 arm:          "352fcc04f48ff02c555135eaab302c0c933a68a9fb7c8b5c050a29505db50262",
         intel:        "154c4d186e7b145d10888fa59c7fbe6938877a08f9804efe8e6c617003900ef8",
         arm64_linux:  "6dd2f3412de638536397c206257526e9a3b026344d300cce00c75b8a12adb7df",
         x86_64_linux: "afdb9cbb37e67cf234ff54f202dde6c575590466bc75e9ecdaf16e6d72a460dd"

  on_macos do
    app "GoLand.app"
    command_wrapper "goland",
                    executable: "/usr/bin/open",
                    args:       ["-na", "GoLand.app", "--args"]

    uninstall launchctl: "application.com.jetbrains.app.daemon.*",
              quit:      "com.jetbrains.goland"

    zap trash: [
      "~/Library/Application Support/JetBrains/GoLand",
      "~/Library/Application Support/JetBrains/GoLand#{version.major_minor}",
      "~/Library/Caches/JetBrains/GoLand#{version.major_minor}",
      "~/Library/Logs/JetBrains/GoLand#{version.major_minor}",
      "~/Library/Preferences/com.jetbrains.goland.plist",
      "~/Library/Preferences/GoLand#{version.major_minor}",
      "~/Library/Saved Application State/com.jetbrains.goland.SavedState",
    ]
  end
  on_linux do
    binary "GoLand-#{version.csv.first}/bin/goland"
    artifact "GoLand-#{version.csv.first}/bin/goland.svg",
             target: "~/.local/share/icons/hicolor/scalable/apps/goland.svg"

    postflight_steps do
      mkdir_p ".local/share/applications", base: :home
      write_file ".local/share/applications/goland.desktop", <<~EOS, base: :home
        [Desktop Entry]
        Version=1.0
        Type=Application
        Name=GoLand
        Comment=Go (golang) IDE
        Exec={{HOMEBREW_PREFIX}}/bin/goland %u
        Icon=goland
        Terminal=false
        Categories=Development;IDE;
        StartupWMClass=jetbrains-goland
      EOS
    end

    uninstall_postflight_steps do
      remove ".local/share/applications/goland.desktop", base: :home
    end

    zap trash: [
      "~/.cache/JetBrains/GoLand#{version.major_minor}",
      "~/.config/JetBrains/GoLand#{version.major_minor}",
      "~/.local/share/JetBrains/GoLand#{version.major_minor}",
    ]
  end

  url "https://download.jetbrains.com/go/goland-#{version.csv.first}#{arch}.#{os}"
  name "Goland"
  desc "Go (golang) IDE"
  homepage "https://www.jetbrains.com/go/"

  livecheck do
    url "https://data.services.jetbrains.com/products/releases?code=GO&latest=true&type=release"
    strategy :json do |json|
      json["GO"]&.map do |release|
        version = release["version"]
        build = release["build"]
        next if version.blank? || build.blank?

        "#{version},#{build}"
      end
    end
  end

  auto_updates true
end
