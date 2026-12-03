cask "cemu" do
  version "2.0"
  sha256 arm:          "e554ca753f263b2ebba75d36c1e724b5a31b35a24c19bd004c70c59b8135abc8",
         intel:        "ab903065536cd393f7c8c118be929753be542d4ab9314d91c3258daa87b6290a",
         x86_64_linux: "88a310e58683a58b4d856325957704736dccc65c9607b275af97d8148c119d3d"

  on_macos do
    arch arm: "arm", intel: "intel"

    url "https://github.com/CE-Programming/CEmu/releases/download/v#{version}/CEmu-v#{version}_macOS_Qt6_#{arch}.dmg"

    app "CEmu.app"

    zap trash: [
      "~/Library/Preferences/cemu-dev",
      "~/Library/Preferences/com.yourcompany.CEmu.plist",
    ]
  end
  on_linux do
    url "https://github.com/CE-Programming/CEmu/releases/download/v#{version}/CEmu-v#{version}_linux_Qt6-static.zip"

    depends_on arch: :x86_64

    binary "CEmu", target: "cemu"

    postflight_steps do
      mkdir_p ".local/share/applications", base: :home
      mkdir_p ".local/share/icons/hicolor/256x256/apps", base: :home
      if_path_exists(
        "{{HOMEBREW_PREFIX}}/Homebrew/Library/Taps/prudviteja99/homebrew-tools/icons/cemu.png",
      ) do
        copy "{{HOMEBREW_PREFIX}}/Homebrew/Library/Taps/prudviteja99/homebrew-tools/icons/cemu.png",
             ".local/share/icons/hicolor/256x256/apps/cemu.png",
             target_base: :home
      end
      write_file ".local/share/applications/cemu.desktop", <<~EOS, base: :home
        [Desktop Entry]
        Version=1.0
        Type=Application
        Name=CEmu
        Comment=TI-84 Plus CE and TI-83 Premium CE calculator emulator
        Exec={{HOMEBREW_PREFIX}}/bin/cemu %U
        Icon=cemu
        Terminal=false
        Categories=Education;Emulator;
        StartupWMClass=CEmu
      EOS
    end

    uninstall_postflight_steps do
      remove ".local/share/applications/cemu.desktop", base: :home
      remove ".local/share/icons/hicolor/256x256/apps/cemu.png", base: :home
    end

    zap trash: "~/.config/cemu-dev"
  end

  name "CEmu"
  desc "TI-84 Plus CE and TI-83 Premium CE calculator emulator"
  homepage "https://ce-programming.github.io/CEmu/"

  livecheck do
    url "https://github.com/CE-Programming/CEmu"
    strategy :github_latest
  end
end
