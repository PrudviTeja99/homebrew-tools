cask "rider" do
  arch arm: "-aarch64"
  os macos: "dmg", linux: "tar.gz"

  version "2026.3.0.2,263.7307.355"
  sha256 arm:          "09c41ce0f3aa5dc3df7fd14cc002f2a73e0490e5c85f869ad7292de44e093bbc",
         intel:        "87dd09dcf23e884501b603e251492dd9cbf92073cd7a9921ed4017422238b6d0",
         arm64_linux:  "b6a229cddaea292e8214dbfae9a670dd0a7a1693c3eafa6cc05f9dbd48c76685",
         x86_64_linux: "d3e843135970d48c58033690229bf5965497ab5b1e11bac1b9e70743232203b7"

  on_macos do
    app "Rider.app"
    command_wrapper "rider",
                    executable: "#{appdir}/Rider.app/Contents/MacOS/rider"

    uninstall quit: "com.jetbrains.rider"

    zap trash: [
      "~/Library/Application Support/Rider#{version.major_minor}",
      "~/Library/Caches/Rider#{version.major_minor}",
      "~/Library/Logs/Rider#{version.major_minor}",
      "~/Library/Preferences/com.jetbrains.rider.plist",
      "~/Library/Preferences/jetbrains.rider.71e559ef.plist",
      "~/Library/Preferences/Rider#{version.major_minor}",
      "~/Library/Saved Application State/com.jetbrains.rider.savedState",
    ]
  end
  on_linux do
    binary "JetBrains Rider-#{version.csv.first}/bin/rider"
    artifact "JetBrains Rider-#{version.csv.first}/bin/rider.svg",
             target: "~/.local/share/icons/hicolor/scalable/apps/rider.svg"

    postflight_steps do
      mkdir_p ".local/share/applications", base: :home
      write_file ".local/share/applications/rider.desktop", <<~EOS, base: :home
        [Desktop Entry]
        Version=1.0
        Type=Application
        Name=JetBrains Rider
        Comment=.NET IDE
        Exec={{HOMEBREW_PREFIX}}/bin/rider %u
        Icon=rider
        Terminal=false
        Categories=Development;IDE;
        StartupWMClass=jetbrains-rider
      EOS
    end

    uninstall_postflight_steps do
      remove ".local/share/applications/rider.desktop", base: :home
    end

    zap trash: [
      "~/.cache/JetBrains/Rider#{version.major_minor}",
      "~/.config/JetBrains/Rider#{version.major_minor}",
      "~/.local/share/JetBrains/Rider#{version.major_minor}",
    ]
  end

  url "https://download.jetbrains.com/rider/JetBrains.Rider-#{version.csv.first}#{arch}.#{os}"
  name "JetBrains Rider"
  desc ".NET IDE"
  homepage "https://www.jetbrains.com/rider/"

  livecheck do
    url "https://data.services.jetbrains.com/products/releases?code=RD&latest=true&type=release"
    strategy :json do |json|
      json["RD"]&.map do |release|
        version = release["version"]
        build = release["build"]
        next if version.blank? || build.blank?

        "#{version},#{build}"
      end
    end
  end

  auto_updates true
end
