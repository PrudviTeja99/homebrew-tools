cask "cemu" do
  version "3.1"
  sha256 arm:          "19fbb7b7b62e272d2f5c2a5e0e83d8a213ae79f62dd5ac5665e7a7b505db2906",
         intel:        "08b258cf1ad7d9f9a6a454a76fdf397116dfc812ebf2020aae6951764b02b49e",
         arm64_linux:  "4a566bdd3b55aaab556cc09e743d3029b5cf971c18f5e5f2ff534c2e271ab6b4",
         x86_64_linux: "975a921fdaa5a9119f9809ca402b259adbf23bbbd148399e51f76b12726f7ba8"

  on_macos do
    arch arm: "arm", intel: "intel"

    url "https://github.com/CE-Programming/CEmu/releases/download/v#{version}/CEmu-v#{version}_mac_#{arch}.dmg"

    app "CEmu.app"

    zap trash: [
      "~/Library/Preferences/cemu-dev",
      "~/Library/Preferences/com.yourcompany.CEmu.plist",
    ]
  end
  on_linux do
    arch arm: "linux-arm64", intel: "linux64"

    url "https://github.com/CE-Programming/CEmu/releases/download/v#{version}/CEmu-v#{version}_#{arch}_static"

    container type: :naked

    binary "CEmu-v#{version}_#{arch}_static", target: "cemu"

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
