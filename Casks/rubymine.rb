cask "rubymine" do
  arch arm: "-aarch64"
  os macos: "dmg", linux: "tar.gz"

  version "2026.3.2.1,263.9005.129"
  sha256 arm:          "250a833993ce78562bd4d96581f4792f9e19db142989534ccd084d3438765292",
         intel:        "266737f2fa7d1425bfffc5c91b37156f58a5e900981b930936b11a28d5497f99",
         arm64_linux:  "84b5b86cbfcd530e94be944725b039209cb1d1c42f1d04ba390800018059404d",
         x86_64_linux: "0b2e8bbfaa134e8b7d56b585a3ffe1f52c5e0582c680b3e77901e2890bb92c4f"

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
