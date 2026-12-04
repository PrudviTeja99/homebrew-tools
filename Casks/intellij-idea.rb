cask "intellij-idea" do
  arch arm: "-aarch64"

  version "2026.3.1,263.8311.190"
  sha256 arm:          "89d8c21ea4022bb97f491cb8bec23e4df2290bd9cebb41591b2ca6e946f26d30",
         intel:        "652f448ad40200a44246ddb79f37a659858bb0d5334f161970633e0384748947",
         arm64_linux:  "bef5dfd232464f0d0a872ce520ec473e8a0b16faa9e6ed231610d73d8f58c538",
         x86_64_linux: "4c7d26bd9241e188f6a419c22d22ce08510fd0a769489573626987bed15ea4f5"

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
