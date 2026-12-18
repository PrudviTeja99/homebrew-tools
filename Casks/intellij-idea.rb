cask "intellij-idea" do
  arch arm: "-aarch64"

  version "2026.3.2,263.9005.84"
  sha256 arm:          "f0adb58fcf9bf115f8d5c066684db4e84058b084055e8d3e7058fd6cda2761ba",
         intel:        "33c058cb1cd8fd93516d84f2122edc2097f0d6058dacea94ab736de90e8ad9a4",
         arm64_linux:  "4ab466d8a656d77098e6148545f70e03a62794df356512003b03b73d8620d6a4",
         x86_64_linux: "c19461659dc07ec581cb4e43b8ad1849a4242bd90b574395187748cc1e879070"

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
