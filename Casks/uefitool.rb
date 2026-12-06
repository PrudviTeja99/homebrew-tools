cask "uefitool" do
  version "A77"
  sha256 arm:          "9e737e49d9851611ce627b7781c35e7251285d6646c811d6bf472f87317727ac",
         intel:        "9e737e49d9851611ce627b7781c35e7251285d6646c811d6bf472f87317727ac",
         x86_64_linux: "1bf9dc8dc66f613780ebacfb053c69fcc59699f06e102c7dcdd15dea43c61089"

  on_macos do
    url "https://github.com/LongSoft/UEFITool/releases/download/#{version}/UEFITool_NE_#{version}_universal_mac.dmg"

    app "UEFITool.app"

    zap trash: "~/Library/Preferences/me.coderush.UEFITool.plist"
  end
  on_linux do
    url "https://github.com/LongSoft/UEFITool/releases/download/#{version}/UEFITool_NE_#{version}_x64_linux.zip"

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
    regex(/^(A\d+)$/i)
    strategy :github_latest
  end
end
