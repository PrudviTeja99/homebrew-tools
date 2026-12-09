cask "wordpresscom" do
  version "8.2.7"
  sha256 arm:          "d6835755be1ac98847aa51370013076b23bf58b0d953e92cbe9808465d4bc39d",
         intel:        "51d6c45bc87728b8531729bf7a01ec6a7be731c187d4e4eeeb97f8d0ddfaedad",
         x86_64_linux: "26da4dc227b0af8fbc01004dc98134031d3991311b4a101ae7486f3c8c960389"

  on_macos do
    arch arm: "arm64", intel: "x64"

    url "https://github.com/Automattic/wp-desktop/releases/download/v#{version}/wordpress.com-macOS-dmg-#{version}-#{arch}.dmg"

    depends_on macos: :monterey

    app "WordPress.com.app"

    uninstall quit: "com.automattic.wordpress"

    zap trash: [
      "~/Library/Application Support/Caches/wordpressdesktop-updater",
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.automattic.wordpress.sfl*",
      "~/Library/Application Support/Wordpress.com",
      "~/Library/Caches/com.automattic.wordpress",
      "~/Library/Caches/com.automattic.wordpress.ShipIt",
      "~/Library/HTTPStorages/com.automattic.wordpress",
      "~/Library/Preferences/ByHost/com.automattic.wordpress.ShipIt.*.plist",
      "~/Library/Preferences/com.automattic.wordpress*.plist",
      "~/Library/Saved Application State/com.automattic.wordpress.savedState",
    ]
  end
  on_linux do
    url "https://github.com/Automattic/wp-desktop/releases/download/v#{version}/wordpress.com-linux-x64-#{version}.tar.gz"

    depends_on arch: :x86_64

    binary "wordpress.com-linux-x64-#{version}/wpcom", target: "wordpresscom"

    postflight_steps do
      mkdir_p ".local/share/applications", base: :home
      mkdir_p ".local/share/icons/hicolor/256x256/apps", base: :home
      if_path_exists(
        "{{HOMEBREW_PREFIX}}/Homebrew/Library/Taps/prudviteja99/homebrew-tools/icons/wordpresscom.png",
      ) do
        copy "{{HOMEBREW_PREFIX}}/Homebrew/Library/Taps/prudviteja99/homebrew-tools/icons/wordpresscom.png",
             ".local/share/icons/hicolor/256x256/apps/wordpresscom.png",
             target_base: :home
      end
      write_file ".local/share/applications/wordpresscom.desktop", <<~EOS, base: :home
        [Desktop Entry]
        Version=1.0
        Type=Application
        Name=WordPress.com
        Comment=WordPress client
        Exec={{HOMEBREW_PREFIX}}/bin/wordpresscom %U
        Icon=wordpresscom
        Terminal=false
        Categories=Network;WebDevelopment;
        StartupWMClass=WordPress.com
      EOS
    end

    uninstall_postflight_steps do
      remove ".local/share/applications/wordpresscom.desktop", base: :home
      remove ".local/share/icons/hicolor/256x256/apps/wordpresscom.png", base: :home
    end

    zap trash: [
      "~/.config/WordPress.com",
      "~/.config/WordPressDesktop",
    ]
  end

  name "WordPress.com"
  desc "WordPress client"
  homepage "https://apps.wordpress.com/desktop/"

  livecheck do
    url "https://github.com/Automattic/wp-desktop"
    strategy :github_latest
  end

  auto_updates true
end
