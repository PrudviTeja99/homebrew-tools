cask "rubymine" do
  arch arm: "-aarch64"
  os macos: "dmg", linux: "tar.gz"

  version "2026.3.2,263.9005.80"
  sha256 arm:          "d58c684502b55fa8e3760b3573f84a2ebefaff3db2dedb501baf42e4b5d98ea4",
         intel:        "f2bf9616b0b0b0a2eb7933234c787a03914a9d5c765d15b8f0433c7441eb15f4",
         arm64_linux:  "e70786807733b8789e5486d364e3f8eee3cf2261fe3e40340ba01754d174ffc3",
         x86_64_linux: "6f5ea2b3c3863d823bc18ba5378487b5bb74c28a827a254ba43c78106149834d"

  on_macos do
    depends_on macos: :monterey

    app "RubyMine.app"
    command_wrapper "rubymine",
                    executable: "/usr/bin/open",
                    args:       ["-na", "RubyMine.app", "--args"]

    uninstall launchctl: "application.com.jetbrains.app.daemon.*",
              quit:      "com.jetbrains.rubymine"

    zap trash: [
      "~/Library/Application Support/RubyMine#{version.major_minor}",
      "~/Library/Caches/RubyMine#{version.major_minor}",
      "~/Library/Logs/RubyMine#{version.major_minor}",
      "~/Library/Preferences/com.jetbrains.rubymine.plist",
      "~/Library/Preferences/RubyMine#{version.major_minor}",
    ]
  end
  on_linux do
    binary "RubyMine-#{version.csv.first}/bin/rubymine"
    artifact "RubyMine-#{version.csv.first}/bin/rubymine.svg",
             target: "~/.local/share/icons/hicolor/scalable/apps/rubymine.svg"

    postflight_steps do
      mkdir_p ".local/share/applications", base: :home
      write_file ".local/share/applications/rubymine.desktop", <<~EOS, base: :home
        [Desktop Entry]
        Version=1.0
        Type=Application
        Name=RubyMine
        Comment=Ruby on Rails IDE
        Exec={{HOMEBREW_PREFIX}}/bin/rubymine %u
        Icon=rubymine
        Terminal=false
        Categories=Development;IDE;
        StartupWMClass=jetbrains-rubymine
      EOS
    end

    uninstall_postflight_steps do
      remove ".local/share/applications/rubymine.desktop", base: :home
    end

    zap trash: [
      "~/.cache/JetBrains/RubyMine#{version.major_minor}",
      "~/.config/JetBrains/RubyMine#{version.major_minor}",
      "~/.local/share/JetBrains/RubyMine#{version.major_minor}",
    ]
  end

  url "https://download.jetbrains.com/ruby/RubyMine-#{version.csv.first}#{arch}.#{os}"
  name "RubyMine"
  desc "Ruby on Rails IDE"
  homepage "https://www.jetbrains.com/ruby/"

  livecheck do
    url "https://data.services.jetbrains.com/products/releases?code=RM&latest=true&type=release"
    strategy :json do |json|
      json["RM"]&.map do |release|
        version = release["version"]
        build = release["build"]
        next if version.blank? || build.blank?

        "#{version},#{build}"
      end
    end
  end

  auto_updates true
end
