cask "fs-uae-emulator" do
  arch arm: "ARM64", intel: "x86-64"
  os macos: "macOS", linux: "Linux"
  ext = on_system_conditional macos: "dmg", linux: "tar.xz"

  version "3.2.35"
  sha256 arm:          "ef8115986c0ddb987dc024f159da59f788b96d20f7b77ca97b465a9f4492eff8",
         intel:        "f291c2c93f575115c4ffbc73be3144bbec88e39e590a1932e443e67eb735128f",
         arm64_linux:  "1c06913ac370d97cb102de8a9387172d82678b74668b1c1ff3f15333f691b90e",
         x86_64_linux: "dbecec21bba0d66c4b3d1e280c7dba472511c1c04ff07c34757c46d596cd07ca"

  on_macos do
    livecheck do
      url "https://fs-uae.net/download/macos/"
      regex(/href=.*?FS[._-]UAE[._-](\d+(?:\.\d+)+)[._-]macOS[._-]#{arch}/i)
    end

    app "FS-UAE.app"

    zap trash: [
      "~/Library/Preferences/fs-uae",
      "~/Library/Saved Application State/no.fengestad.fs-uae.savedState",
    ]
  end
  on_linux do
    livecheck do
      url "https://github.com/FrodeSolheim/fs-uae"
      strategy :github_latest
    end

    binary "FS-UAE/Linux/#{arch}/fs-uae"

    postflight_steps do
      mkdir_p ".local/share/applications", base: :home
      mkdir_p ".local/share/icons/hicolor/256x256/apps", base: :home
      if_path_exists(
        "{{HOMEBREW_PREFIX}}/Homebrew/Library/Taps/prudviteja99/homebrew-tools/icons/fs-uae-emulator.png",
      ) do
        copy "{{HOMEBREW_PREFIX}}/Homebrew/Library/Taps/prudviteja99/homebrew-tools/icons/fs-uae-emulator.png",
             ".local/share/icons/hicolor/256x256/apps/fs-uae-emulator.png",
             target_base: :home
      end
      write_file ".local/share/applications/fs-uae-emulator.desktop", <<~EOS, base: :home
        [Desktop Entry]
        Version=1.0
        Type=Application
        Name=FS-UAE
        Comment=Amiga emulator
        Exec={{HOMEBREW_PREFIX}}/bin/fs-uae %U
        Icon=fs-uae-emulator
        Terminal=false
        Categories=Game;Emulator;
        StartupWMClass=fs-uae
      EOS
    end

    uninstall_postflight_steps do
      remove ".local/share/applications/fs-uae-emulator.desktop", base: :home
      remove ".local/share/icons/hicolor/256x256/apps/fs-uae-emulator.png", base: :home
    end

    zap trash: [
      "~/.cache/fs-uae",
      "~/.config/fs-uae",
    ]
  end

  url "https://github.com/FrodeSolheim/fs-uae/releases/download/v#{version}/FS-UAE_#{version}_#{os}_#{arch}.#{ext}"
  name "FS-UAE"
  desc "Amiga emulator"
  homepage "https://fs-uae.net/"

  depends_on cask: "fs-uae-launcher"
end
