cask "rubymine" do
  arch arm: "-aarch64"
  os macos: "dmg", linux: "tar.gz"

  version "2026.3.1,263.8311.191"
  sha256 arm:          "4800f84fbbdc78de3371e6dda65126703906dc592c5aaaa8d54ddb88a0bc7ef6",
         intel:        "43c05e424583e9a833f8e0f047667cb1627863f23085b07e3488cb666149e074",
         arm64_linux:  "7565a17b67f6baa8d009f6a429c40a3087993c6bb0fff75b410d3fc77ba2f9bc",
         x86_64_linux: "e57a9b824b7876ff80024355ff3165c535440647ca3cc25692515fd8573327a1"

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
