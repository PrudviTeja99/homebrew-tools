cask "intellij-idea" do
  arch arm: "-aarch64"

  version "2026.3.0.1,263.7307.353"
  sha256 arm:          "b855345099ee8402e2e6c529d69467d1581dd90a65477e7a76b0b119f21fda4e",
         intel:        "d334d0d4dd394db59c4c08db452ce601ce655df3d842e1845263d7fbdf80d3c0",
         arm64_linux:  "72cd5618cece2d06e4cfa6fb4b692fcdc7e6d59aaf811e67e9ba4871e02495b6",
         x86_64_linux: "def869cc0109273f5a144ac669c739029e9bd5178d137213b8d15298c0055858"

  on_macos do
    url "https://download.jetbrains.com/idea/ideaIU-#{version.csv.first}#{arch}.dmg"

    app "IntelliJ IDEA.app"
    command_wrapper "idea",
                    executable: "#{appdir}/IntelliJ IDEA.app/Contents/MacOS/idea"

    uninstall launchctl: "application.com.jetbrains.app.daemon.*",
              quit:      "com.jetbrains.intellij"

    zap trash: [
      "~/Library/Application Support/JetBrains/IntelliJIdea#{version.major_minor}",
      "~/Library/Caches/JetBrains/IntelliJIdea#{version.major_minor}",
      "~/Library/Logs/JetBrains/IntelliJIdea#{version.major_minor}",
      "~/Library/Preferences/com.jetbrains.intellij.plist",
      "~/Library/Preferences/IntelliJIdea#{version.major_minor}",
      "~/Library/Preferences/jetbrains.idea.*.plist",
      "~/Library/Saved Application State/com.jetbrains.intellij.savedState",
    ]
  end
  on_linux do
    url "https://download.jetbrains.com/idea/idea-#{version.csv.first}#{arch}.tar.gz"

    binary "idea-IU-#{version.csv.second}/bin/idea"
    artifact "idea-IU-#{version.csv.second}/bin/idea.svg",
             target: "~/.local/share/icons/hicolor/scalable/apps/intellij-idea.svg"

    postflight_steps do
      mkdir_p ".local/share/applications", base: :home
      write_file ".local/share/applications/intellij-idea.desktop", <<~EOS, base: :home
        [Desktop Entry]
        Version=1.0
        Type=Application
        Name=IntelliJ IDEA Ultimate
        Comment=Java IDE by JetBrains
        Exec={{HOMEBREW_PREFIX}}/bin/idea %u
        Icon=intellij-idea
        Terminal=false
        Categories=Development;IDE;
        StartupWMClass=jetbrains-idea
      EOS
    end

    uninstall_postflight_steps do
      remove ".local/share/applications/intellij-idea.desktop", base: :home
    end

    zap trash: [
      "~/.cache/JetBrains/IntelliJIdea#{version.major_minor}",
      "~/.config/JetBrains/IntelliJIdea#{version.major_minor}",
      "~/.local/share/JetBrains/IntelliJIdea#{version.major_minor}",
    ]
  end

  name "IntelliJ IDEA Ultimate"
  desc "Java IDE by JetBrains"
  homepage "https://www.jetbrains.com/idea/"

  livecheck do
    url "https://data.services.jetbrains.com/products/releases?code=IIU&latest=true&type=release"
    strategy :json do |json|
      json["IIU"]&.map do |release|
        version = release["version"]
        build = release["build"]
        next if version.blank? || build.blank?

        "#{version},#{build}"
      end
    end
  end

  auto_updates true
  conflicts_with cask: "intellij-idea@eap"
end
