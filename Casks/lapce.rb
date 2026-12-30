cask "lapce" do
  version "0.4.6"
  sha256 arm:          "d4ba42218148446c265c6a823107a969b3b0dca5e14df834563f2859927228f5",
         intel:        "d4ba42218148446c265c6a823107a969b3b0dca5e14df834563f2859927228f5",
         arm64_linux:  "7a249eb41bc9f8ddbd94abb51ccdc1d233e33927e6eb9c63e103ea1d9c1530ec",
         x86_64_linux: "7a0945e6862bbe207316ba05ac5d634fc8a55069b61e4ec8989af632250d0984"

  on_macos do
    url "https://github.com/lapce/lapce/releases/download/v#{version}/Lapce-macos.dmg"

    app "Lapce.app"
    binary "#{appdir}/Lapce.app/Contents/MacOS/lapce"

    uninstall quit: "io.lapce"

    zap trash: [
      "~/.lapce",
      "~/Library/Application Support/dev.lapce.Lapce-Stable",
      "~/Library/Application Support/Lapce",
      "~/Library/Saved Application State/io.lapce.savedState",
    ]
  end
  on_linux do
    arch arm: "arm64", intel: "amd64"

    url "https://github.com/lapce/lapce/releases/download/v#{version}/lapce-linux-#{arch}.tar.gz"

    binary "Lapce/lapce"

    postflight_steps do
      mkdir_p ".local/share/applications", base: :home
      mkdir_p ".local/share/icons/hicolor/256x256/apps", base: :home
      if_path_exists(
        "{{HOMEBREW_PREFIX}}/Homebrew/Library/Taps/prudviteja99/homebrew-tools/icons/lapce.png",
      ) do
        copy "{{HOMEBREW_PREFIX}}/Homebrew/Library/Taps/prudviteja99/homebrew-tools/icons/lapce.png",
             ".local/share/icons/hicolor/256x256/apps/lapce.png",
             target_base: :home
      end
      write_file ".local/share/applications/lapce.desktop", <<~EOS, base: :home
        [Desktop Entry]
        Version=1.0
        Type=Application
        Name=Lapce
        Comment=Lightning-fast and powerful code editor written in Rust
        Exec={{HOMEBREW_PREFIX}}/bin/lapce %F
        Icon=lapce
        Terminal=false
        Categories=TextEditor;Development;IDE;
        StartupWMClass=Lapce
      EOS
    end

    uninstall_postflight_steps do
      remove ".local/share/applications/lapce.desktop", base: :home
      remove ".local/share/icons/hicolor/256x256/apps/lapce.png", base: :home
    end

    zap trash: [
      "~/.config/lapce-stable",
      "~/.local/share/lapce-stable",
    ]
  end

  name "Lapce"
  desc "Open source code editor written in Rust"
  homepage "https://lapce.dev/"

  livecheck do
    url "https://github.com/lapce/lapce"
    strategy :github_latest
  end
end
