cask "goland" do
  arch arm: "-aarch64"
  os macos: "dmg", linux: "tar.gz"

  version "2026.3.2,263.9005.82"
  sha256 arm:          "940c0a160cab3a9b8be21c1c69bb487b67949d704c168e3306307811d451d633",
         intel:        "33e8f2cc8651d380e5a0bd7c0edf286890606982461a7f2eb51125163c45dfc7",
         arm64_linux:  "7e301211a74f36eef6434c3d6e4a5c1cb8c3ddae3941bffde2a6d7b51a35336a",
         x86_64_linux: "49be0de619168c00f5530cfa31f99c757e16d4344df9fbfb4c1cdc649901a3d3"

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
