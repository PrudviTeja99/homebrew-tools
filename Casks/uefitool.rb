cask "uefitool" do
  version "0.42.0"
  sha256 arm:          "7c000622668d4bae5777a2e6d11b28fb8dda69db0785656f758c0250dd0e528d",
         intel:        "7c000622668d4bae5777a2e6d11b28fb8dda69db0785656f758c0250dd0e528d",
         x86_64_linux: "03ba337ca2986099c3401b0dccac3ef25a7f595ffd7c862c8c0983d6618708ad"

  on_macos do
    url "https://github.com/LongSoft/UEFITool/releases/download/v#{version}/UEFITool_#{version}_universal_mac.dmg"

    app "UEFITool.app"

    zap trash: "~/Library/Preferences/me.coderush.UEFITool.plist"
  end
  on_linux do
    url "https://github.com/LongSoft/UEFITool/releases/download/v#{version}/UEFITool_#{version}_x64_linux.zip"

    depends_on arch: :x86_64

    binary "uefitool"

    postflight_steps do
      mkdir_p ".local/share/applications", base: :home
      mkdir_p ".local/share/icons/hicolor/256x256/apps", base: :home
      if_path_exists(
        "{{HOMEBREW_PREFIX}}/Homebrew/Library/Taps/prudviteja99/homebrew-tools/icons/uefitool.png",
      ) do
        copy "{{HOMEBREW_PREFIX}}/Homebrew/Library/Taps/prudviteja99/homebrew-tools/icons/uefitool.png",
             ".local/share/icons/hicolor/256x256/apps/uefitool.png",
             target_base: :home
      end
      write_file ".local/share/applications/uefitool.desktop", <<~EOS, base: :home
        [Desktop Entry]
        Version=1.0
        Type=Application
        Name=UEFITool
        Comment=UEFI firmware image viewer
        Exec={{HOMEBREW_PREFIX}}/bin/uefitool %f
        Icon=uefitool
        Terminal=false
        Categories=Development;Utility;
        StartupWMClass=uefitool
      EOS
    end

    uninstall_postflight_steps do
      remove ".local/share/applications/uefitool.desktop", base: :home
      remove ".local/share/icons/hicolor/256x256/apps/uefitool.png", base: :home
    end

    zap trash: "~/.config/me.coderush/UEFITool.conf"
  end

  name "UEFITool"
  desc "UEFI firmware image viewer"
  homepage "https://github.com/LongSoft/UEFITool"

  livecheck do
    url "https://github.com/LongSoft/UEFITool"
    strategy :github_latest
  end
end
