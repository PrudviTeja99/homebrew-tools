cask "fs-uae-launcher" do
  arch arm: "ARM64", intel: "x86-64"
  os macos: "macOS", linux: "Linux"
  ext = on_system_conditional macos: "dmg", linux: "tar.xz"

  version "3.2.35"
  sha256 arm:          "859a5889e82df6d59b3e23ea6f96313e3ab59ee4bedc9ee0ff9aa86a1113fa71",
         intel:        "d7d23200cdb1f568f97336d6b48f9ef6d3cf58a9e628b7feba5c4ff38cb08d39",
         arm64_linux:  "a4db5666722d3fd6fa9cac0968b159906d7e05f3cc42db9621809eea4bc865f5",
         x86_64_linux: "3728d69e0da3040c84c0dabbddbeb2855804ebd670e31e7eb06b0d0357d38ccc"

  on_macos do
    livecheck do
      url "https://fs-uae.net/download/macos/"
      regex(/href=.*?FS[._-]UAE[._-]Launcher[._-](\d+(?:\.\d+)+)[._-]macOS[._-]#{arch}/i)
    end

    app "FS-UAE Launcher.app"

    zap trash: [
      "~/Library/Preferences/fs-uae-launcher",
      "~/Library/Saved Application State/no.fengestad.fs-uae-launcher.savedState",
    ]
  end
  on_linux do
    livecheck do
      url "https://github.com/FrodeSolheim/fs-uae-launcher"
      strategy :github_latest
    end

    binary "FS-UAE-Launcher/Linux/#{arch}/fs-uae-launcher"

    postflight_steps do
      mkdir_p ".local/share/applications", base: :home
      mkdir_p ".local/share/icons/hicolor/256x256/apps", base: :home
      if_path_exists(
        "{{HOMEBREW_PREFIX}}/Homebrew/Library/Taps/prudviteja99/homebrew-tools/icons/fs-uae-launcher.png",
      ) do
        copy "{{HOMEBREW_PREFIX}}/Homebrew/Library/Taps/prudviteja99/homebrew-tools/icons/fs-uae-launcher.png",
             ".local/share/icons/hicolor/256x256/apps/fs-uae-launcher.png",
             target_base: :home
      end
      write_file ".local/share/applications/fs-uae-launcher.desktop", <<~EOS, base: :home
        [Desktop Entry]
        Version=1.0
        Type=Application
        Name=FS-UAE Launcher
        Comment=Amiga emulator launcher
        Exec={{HOMEBREW_PREFIX}}/bin/fs-uae-launcher %U
        Icon=fs-uae-launcher
        Terminal=false
        Categories=Game;Emulator;
        StartupWMClass=fs-uae-launcher
      EOS
    end

    uninstall_postflight_steps do
      remove ".local/share/applications/fs-uae-launcher.desktop", base: :home
      remove ".local/share/icons/hicolor/256x256/apps/fs-uae-launcher.png", base: :home
    end

    zap trash: [
      "~/.cache/fs-uae-launcher",
      "~/.config/fs-uae",
      "~/.config/fs-uae-launcher",
    ]
  end

  url "https://github.com/FrodeSolheim/fs-uae-launcher/releases/download/v#{version}/FS-UAE-Launcher_#{version}_#{os}_#{arch}.#{ext}"
  name "FS-UAE Launcher"
  desc "Amiga emulator launcher"
  homepage "https://fs-uae.net/"
end
