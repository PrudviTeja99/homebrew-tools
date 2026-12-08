cask "rider" do
  arch arm: "-aarch64"
  os macos: "dmg", linux: "tar.gz"

  version "2026.3.1,263.8311.205"
  sha256 arm:          "47a55d620ed21e92b98a9cabec6c1112e5b7d503a053809a58f189dd759283f3",
         intel:        "8af81ffdb5ec225f0862ab2e039a208ffa3fcd8fd39e93f4d792da6c72ae9680",
         arm64_linux:  "f27da3d0e3878b5e22d553f9ed1def674c7b1a8fe3b443331102acefca7497cd",
         x86_64_linux: "2109cb6526e951fafd581f94ca5a1409f58623d52160fac77b3b86a19d8731f2"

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
