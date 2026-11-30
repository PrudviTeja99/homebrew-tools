cask "goland" do
  arch arm: "-aarch64"
  os macos: "dmg", linux: "tar.gz"

  version "2026.3.0.1,263.7307.354"
  sha256 arm:          "423537fd95b77c3b2443c272edc23ace7ae4a21576a6427a1211dfb9da1cd132",
         intel:        "36bfb7313079fa3a7aaefd4a19aff73947d0f813f1ad2fe428794245821d85e1",
         arm64_linux:  "bb75db225ebd2c9e7e027153d3524ce87698ec6873aa162dcbcd342b3db183fe",
         x86_64_linux: "69a4c31fc570b5054e2b848117ca4fd279a8014a1c8550a5a065996ab3964e35"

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
