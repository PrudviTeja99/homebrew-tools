cask "clion" do
  arch arm: "-aarch64"
  os macos: "dmg", linux: "tar.gz"

  version "2026.3.2,263.9005.81"
  sha256 arm:          "f73f7e8c72318acf4f5cc9f81de3d94a2375515dcc0c9bb7dd84886d52d993ae",
         intel:        "7a3f5cc7222e12d342baaa49a500576ea916519e7bfdedeb1db01f0cbcdd52bc",
         arm64_linux:  "4bf4ef0965e15b7d85c33e2f2b49a2dc0f3970d3137b04c3dbedcdc00caeb3c7",
         x86_64_linux: "9e9217819580b50eb3deeb322c8a03d23657666991225815033781020c5df4b4"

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
