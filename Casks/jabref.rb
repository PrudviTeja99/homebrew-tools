cask "jabref" do
  version "6.0"
  sha256 arm:          "a8ad2f863c7b475449e8e8f446faad5ec8fea1288c0499351e3d6733c5c9ca56",
         intel:        "4bdf57d25d0b477a99eb2985b70ba25c7d79048e45d4e64c3b09aedf4116cd79",
         arm64_linux:  "cc4a15c85988cf6b27086e0bbae41679a48cae31c480f02a3277ecf4b94cd0b7",
         x86_64_linux: "755cdff39a3ae058521113833341030e1cb5d60839834bef491306af996457eb"

  on_macos do
    arch arm: "silicon", intel: "intel"

    url "https://github.com/JabRef/jabref/releases/download/v#{version}/JabRef-#{version}_#{arch}.dmg"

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
    arch arm: "_arm64"

    url "https://github.com/JabRef/jabref/releases/download/v#{version}/JabRef-portable_linux#{arch}.tar.gz"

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
      "~/.config/jabref",
      "~/.java/.userPrefs/org/jabref",
      "~/.local/share/jabref",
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
