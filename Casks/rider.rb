cask "rider" do
  arch arm: "-aarch64"
  os macos: "dmg", linux: "tar.gz"

  version "2026.3.2,263.9005.99"
  sha256 arm:          "a81343a8ea95f2733638ce467e794b7add667f1c8ae33886a43b718a85b496f6",
         intel:        "560951ddb90bae9d7646a101017c2adbc700f1ec2730fc9dc1d7343dd0d3c51a",
         arm64_linux:  "8fc3c1559f1996d54e6be5ff3ceab57d6a772bf6167c0199b0638efff838bb55",
         x86_64_linux: "d90118f561454c6d3a581940b63c0a1df38bccc3b4f8918317f30873fda2e361"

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
