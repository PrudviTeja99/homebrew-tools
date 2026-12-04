cask "eclipse-java" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macosx-cocoa", linux: "linux-gtk"
  ext = on_system_conditional macos: "dmg", linux: "tar.gz"

  version "4.41,2026-09"
  sha256 arm:          "417e86d866f053d0590a55213e440bf50233a77ed2a9a40680eff37a0b883e50",
         intel:        "35e58dee775990a44f8927e0d381bd5c03a8150a2cffc96f9a7f67688414435c",
         arm64_linux:  "37f8bff91ce2af38bb691ab0608e1184af48cb48ad04da2bb09a9568ba905f8d",
         x86_64_linux: "1a836dcedcc353567f164964ecb251bf0477cffb26dec1cc49bcf6ec12d82eca"

  on_macos do
    # Renamed to avoid conflict with other Eclipse.
    app "Eclipse.app", target: "Eclipse Java.app"

    zap trash: [
      "~/.eclipse",
      "~/eclipse-workspace",
      "~/Library/Preferences/epp.package.java.plist",
      "~/Library/Saved Application State/epp.package.java.savedState",
    ]
  end
  on_linux do
    binary "eclipse/eclipse", target: "eclipse-java"
    artifact "eclipse/icon.xpm",
             target: "~/.local/share/icons/hicolor/48x48/apps/eclipse-java.xpm"

    postflight_steps do
      mkdir_p ".local/share/applications", base: :home
      write_file ".local/share/applications/eclipse-java.desktop", <<~EOS, base: :home
        [Desktop Entry]
        Version=1.0
        Type=Application
        Name=Eclipse IDE for Java Developers
        Comment=Eclipse IDE for Java developers
        Exec={{HOMEBREW_PREFIX}}/bin/eclipse-java
        Icon=eclipse-java
        Terminal=false
        Categories=Development;IDE;Java;
        StartupWMClass=Eclipse
      EOS
    end

    uninstall_postflight_steps do
      remove ".local/share/applications/eclipse-java.desktop", base: :home
    end

    zap trash: [
      "~/.eclipse",
      "~/eclipse-workspace",
    ]
  end

  url "https://www.eclipse.org/downloads/download.php?file=/technology/epp/downloads/release/#{version.csv.second}/R/eclipse-java-#{version.csv.second}-R-#{os}-#{arch}.#{ext}&r=1"
  name "Eclipse IDE for Java Developers"
  desc "Eclipse IDE for Java developers"
  homepage "https://eclipse.org/"

  livecheck do
    url "https://www.eclipse.org/downloads/packages/"
    regex(/eclipse-java-(\d{4}-\d{2})-R-/i)
    strategy :page_match do |page, regex|
      release_dir = page.scan(regex).flatten.max
      next if release_dir.blank?

      simrel_page = Homebrew::Livecheck::Strategy.page_content(
        "https://projects.eclipse.org/releases/#{release_dir}",
      )
      next if simrel_page[:content].blank?

      platform_version = simrel_page[:content][/Eclipse\s+Platform\s+(\d+(?:\.\d+)+)/i, 1] ||
                         simrel_page[:content][/version\s+(\d+(?:\.\d+)+)/i, 1]
      next if platform_version.blank?

      "#{platform_version},#{release_dir}"
    end
  end
end
