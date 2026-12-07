cask "jabref" do
  version "5.15"
  sha256 arm:          "c4637b9bbfa075c9e25636203e0fda73bbf8ef0166ca35866dbdd13d9f589430",
         intel:        "d668ef907b02dfb1941deef5b2896e6bfa343e7ef1aa776effdf248536ae4f99",
         x86_64_linux: "ae2a365bcac73f73e8fbffc0363e125c5ff6453ad89b90ac5891445ceb37e9bb"

  on_macos do
    arch arm: "-arm64"

    url "https://github.com/JabRef/jabref/releases/download/v#{version}/JabRef-#{version}#{arch}.dmg"

    app "JabRef.app"

    zap trash: [
      "/var/db/receipts/JabRef.bom",
      "/var/db/receipts/JabRef.plist",
      "~/Library/Application Support/JabRef",
      "~/Library/Logs/jabref",
      "~/Library/Preferences/org.jabref.cli.plist",
      "~/Library/Saved Application State/org.jabref.cli.savedState",
    ]
  end
  on_linux do
    url "https://github.com/JabRef/jabref/releases/download/v#{version}/JabRef-#{version}-portable_linux.tar.gz"

    depends_on arch: :x86_64

    binary "JabRef/bin/JabRef", target: "jabref"
    artifact "JabRef/lib/JabRef.png",
             target: "~/.local/share/icons/hicolor/256x256/apps/jabref.png"

    postflight_steps do
      mkdir_p ".local/share/applications", base: :home
      write_file ".local/share/applications/jabref.desktop", <<~EOS, base: :home
        [Desktop Entry]
        Version=1.0
        Type=Application
        Name=JabRef
        Comment=Reference manager to edit, manage and search BibTeX files
        Exec={{HOMEBREW_PREFIX}}/bin/jabref %U
        Icon=jabref
        Terminal=false
        Categories=Office;Education;Literature;
        StartupWMClass=org-jabref-gui-JabRefLauncher
      EOS
    end

    uninstall_postflight_steps do
      remove ".local/share/applications/jabref.desktop", base: :home
    end

    zap trash: [
      "~/.cache/JNA",
      "~/.config/jabref",
      "~/.java",
      "~/.java/.userPrefs/org/jabref",
      "~/.local/share/jabref",
      "~/.openjfx",
    ]
  end

  name "JabRef"
  desc "Reference manager to edit, manage and search BibTeX files"
  homepage "https://www.jabref.org/"

  livecheck do
    url "https://github.com/JabRef/jabref"
    strategy :github_latest
  end
end
