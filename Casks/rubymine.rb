cask "rubymine" do
  arch arm: "-aarch64"
  os macos: "dmg", linux: "tar.gz"

  version "2026.3.0.1,263.7307.350"
  sha256 arm:          "b4025788dd9eb0fe227444d56590c80661456f18fb4a79047a1dffef0dca9f53",
         intel:        "83f87ef239cce33055a69369c4d9ecb1de92137b89dd880087027cafc24ba0a2",
         arm64_linux:  "0a39122b26c7e44bb3a73a765395223b5ca2ca198d809673b50b55ec82bcd41c",
         x86_64_linux: "cfdb4fa09c4be6ba64b4acfa6a61a25a0b70ab986dc729dbb89eef8d7a065421"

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
