cask "rider" do
  arch arm: "-aarch64"
  os macos: "dmg", linux: "tar.gz"

  version "2026.3.2.1,263.9005.134"
  sha256 arm:          "59ad77d4c23417829800d81ed4bf88d42d7724752f5fb5f32b2ed5c55f35ae84",
         intel:        "f4fcac4f5ec47257372f3bf41b50e3d3a08bd8fbee87b6e1037c173199a4cb8e",
         arm64_linux:  "40ded62315c71c98dfe3e22bd6e7bfb803892bc31dd3c94f43c627a042caadc1",
         x86_64_linux: "40da63d9821ccf8e4efcc129928c71bc473b8e6f8e9be9dbedf8edb5d8ba0f31"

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
