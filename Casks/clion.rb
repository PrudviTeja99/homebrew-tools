cask "clion" do
  arch arm: "-aarch64"
  os macos: "dmg", linux: "tar.gz"

  version "2026.3.0.2,263.7307.347"
  sha256 arm:          "5affedbb379b512312698e42d04a01a2bd68416a319dc7daa482c4fd21614a70",
         intel:        "faa64a02b5bede83b2ca01193a3d24578b291299dc41282e2b1ea4f72a5c51a9",
         arm64_linux:  "6249e7f24275df95ec010916411e8845755223d1700cf41f81d80affd99730ab",
         x86_64_linux: "a2e9a7de5c851c44df7fdfb073ae709d6c24b8e2d3769bc693381c9292adfef9"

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
