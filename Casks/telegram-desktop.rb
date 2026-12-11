cask "telegram-desktop" do
  version "7.5.3"
  sha256 arm:          "b8a20a21bb48ec9d67aada4435dbe420e540dcbfd5745dae6987ba61cee8fc65",
         intel:        "b8a20a21bb48ec9d67aada4435dbe420e540dcbfd5745dae6987ba61cee8fc65",
         x86_64_linux: "41e235af345d56fc4196c83710d7dc1fc1b3297a56731c04c26ff5599bc916a5"

  on_macos do
    url "https://td.telegram.org/mac/td-setup-mac-#{version}.dmg"

    livecheck do
      url "https://telegram.org/dl/desktop/mac"
      strategy :header_match
    end

    # Renamed to avoid conflict with telegram
    app "Telegram.app", target: "Telegram Desktop.app"

    zap trash: [
      "~/Library/Application Support/Telegram Desktop",
      "~/Library/Preferences/com.tdesktop.Telegram.plist",
      "~/Library/Saved Application State/com.tdesktop.Telegram.savedState",
    ]
  end
  on_linux do
    url "https://td.telegram.org/linux-x64/td-setup-linux-x64-#{version}.tar.xz"

    livecheck do
      url "https://telegram.org/dl/desktop/linux"
      strategy :header_match
    end

    depends_on arch: :x86_64

    binary "Telegram/Telegram", target: "telegram-desktop"

    postflight_steps do
      mkdir_p ".local/share/applications", base: :home
      mkdir_p ".local/share/icons/hicolor/256x256/apps", base: :home
      remove ".local/share/applications/org.telegram.desktop.*.desktop", base: :home
      remove ".local/share/icons/hicolor/256x256/apps/org.telegram.desktop.png", base: :home
      remove ".local/share/icons/hicolor/symbolic/apps/org.telegram.desktop*.svg", base: :home
      if_path_exists(
        "{{HOMEBREW_PREFIX}}/Homebrew/Library/Taps/prudviteja99/homebrew-tools/icons/telegram-desktop.png",
      ) do
        copy "{{HOMEBREW_PREFIX}}/Homebrew/Library/Taps/prudviteja99/homebrew-tools/icons/telegram-desktop.png",
             ".local/share/icons/hicolor/256x256/apps/telegram-desktop.png",
             target_base: :home
      end
      write_file ".local/share/applications/telegram-desktop.desktop", <<~EOS, base: :home
        [Desktop Entry]
        Version=1.0
        Type=Application
        Name=Telegram Desktop
        Comment=Desktop client for Telegram messenger
        Exec=env DESKTOPINTEGRATION=0 {{HOMEBREW_PREFIX}}/bin/telegram-desktop -- %u
        Icon=telegram-desktop
        Terminal=false
        Categories=Network;InstantMessaging;
        MimeType=x-scheme-handler/tg;x-scheme-handler/tonsite;
        StartupWMClass=TelegramDesktop
      EOS
    end

    uninstall_postflight_steps do
      remove ".local/share/applications/telegram-desktop.desktop", base: :home
      remove ".local/share/applications/org.telegram.desktop.*.desktop", base: :home
      remove ".local/share/icons/hicolor/256x256/apps/telegram-desktop.png", base: :home
      remove ".local/share/icons/hicolor/256x256/apps/org.telegram.desktop.png", base: :home
      remove ".local/share/icons/hicolor/symbolic/apps/org.telegram.desktop*.svg", base: :home
    end

    zap trash: "~/.local/share/TelegramDesktop"
  end

  name "Telegram Desktop"
  desc "Desktop client for Telegram messenger"
  homepage "https://desktop.telegram.org/"

  auto_updates true
  conflicts_with cask: "telegram-desktop@beta"
end
