cask "clion" do
  arch arm: "-aarch64"
  os macos: "dmg", linux: "tar.gz"

  version "2026.3.2.1,263.9005.122"
  sha256 arm:          "d434f90249c8e5f1b807e98861880a214bb0a6cdbe53f84d27d2b1e8a5303ac4",
         intel:        "78a17cc18c27a6ad18997e8dd8bfd8b758937ac13475a0d9d66dd6f486ee62af",
         arm64_linux:  "fa7d99c0ae15d65f9d4ed9ef7fc10f6fb3b6122f3b636bded4180fecf6e1e08f",
         x86_64_linux: "5d49fcf318a7fe14c07bb823453baa72c9fc462aa480a10580522957de171650"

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
