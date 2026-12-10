cask "eclipse-java" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macosx-cocoa", linux: "linux-gtk"
  ext = on_system_conditional macos: "dmg", linux: "tar.gz"

  version "2026-12"
  sha256 arm:          "e797246289b8a4941389dec5f29f25fb56de1462e76c24e73cd694407ccfe158",
         intel:        "803df680a69e88fc56f6ae3be8fde7544245b3c277dc640fa727ca951c10076e",
         arm64_linux:  "322ac0ad91334d8f681843a33142ae74edb96f007aeabfabfe32eaabb601a0cc",
         x86_64_linux: "95c649d86a316f35ff365ee8694daa6a172fc7ac33cbbfcda16b146588168615"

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

  url "https://www.eclipse.org/downloads/download.php?file=/technology/epp/downloads/release/#{version}/R/eclipse-java-#{version}-R-#{os}-#{arch}.#{ext}&r=1"
  name "Eclipse IDE for Java Developers"
  desc "Eclipse IDE for Java developers"
  homepage "https://eclipse.org/"

  livecheck do
    url "https://www.eclipse.org/downloads/packages/"
    regex(/eclipse-java-(\d{4}-\d{2})-R-/i)
  end
end
