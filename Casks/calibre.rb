cask "calibre" do
  on_macos do
    on_sonoma :or_older do
      on_big_sur :or_older do
        version "6.29.0"
        sha256 "2f76428ae19617875c5725cd892751a80eb2acdda76e06cd19c2f21a63966998"
      end
      on_monterey do
        version "6.29.0"
        sha256 "2f76428ae19617875c5725cd892751a80eb2acdda76e06cd19c2f21a63966998"
      end
      on_ventura do
        version "9.6.0"
        sha256 "1e20b1a9859eae7411f4ff4fd7f7c64524ca16339d969aeb828b791673d03d4c"
      end
      on_sonoma do
        version "9.20.0"
        sha256 "f8537b8c34f9694eecead09343683ba6f0cebee029926d376ea18c510f998faf"
      end

      livecheck do
        skip "Legacy version"
      end
    end

    on_sequoia :or_newer do
      version "9.22.0"
      sha256 "093d662bdd2994c54da9f2ab85af65110e3832ea08de025ec179d74d49ef7693"

      livecheck do
        url "https://calibre-ebook.com/dist/osx"
        strategy :header_match
      end
    end

    url "https://download.calibre-ebook.com/#{version}/calibre-#{version}.dmg"

    app "calibre.app"
    binary "#{appdir}/calibre.app/Contents/MacOS/calibre-complete"
    binary "#{appdir}/calibre.app/Contents/MacOS/calibre-customize"
    binary "#{appdir}/calibre.app/Contents/MacOS/calibre-debug"
    binary "#{appdir}/calibre.app/Contents/MacOS/calibre-parallel"
    binary "#{appdir}/calibre.app/Contents/MacOS/calibre-server"
    binary "#{appdir}/calibre.app/Contents/MacOS/calibre-smtp"
    binary "#{appdir}/calibre.app/Contents/MacOS/calibredb"
    binary "#{appdir}/calibre.app/Contents/MacOS/ebook-convert"
    binary "#{appdir}/calibre.app/Contents/MacOS/ebook-device"
    binary "#{appdir}/calibre.app/Contents/MacOS/ebook-meta"
    binary "#{appdir}/calibre.app/Contents/MacOS/ebook-polish"
    binary "#{appdir}/calibre.app/Contents/MacOS/fetch-ebook-metadata"
    binary "#{appdir}/calibre.app/Contents/MacOS/lrf2lrs"
    binary "#{appdir}/calibre.app/Contents/MacOS/lrs2lrf"
    binary "#{appdir}/calibre.app/Contents/MacOS/markdown-calibre"
    binary "#{appdir}/calibre.app/Contents/MacOS/web2disk"
    command_wrapper "calibre", executable: "#{appdir}/calibre.app/Contents/MacOS/calibre"
    command_wrapper "ebook-edit", executable: "#{appdir}/calibre.app/Contents/MacOS/ebook-edit"
    command_wrapper "ebook-viewer", executable: "#{appdir}/calibre.app/Contents/MacOS/ebook-viewer"
    command_wrapper "lrfviewer", executable: "#{appdir}/calibre.app/Contents/MacOS/lrfviewer"

    uninstall quit: "net.kovidgoyal.calibre"

    zap delete: "/Library/Caches/calibre-singleinstance-*.lock",
        trash:  [
          "~/Library/Application Support/calibre-ebook.com",
          "~/Library/Caches/calibre",
          "~/Library/Preferences/calibre",
          "~/Library/Preferences/com.calibre-ebook.ebook-viewer.plist",
          "~/Library/Preferences/net.kovidgoyal.calibre.plist",
          "~/Library/Saved Application State/com.calibre-ebook.ebook-viewer.savedState",
          "~/Library/Saved Application State/net.kovidgoyal.calibre.savedState",
        ]
  end
  on_linux do
    arch arm: "arm64", intel: "x86_64"

    version "9.22.0"
    sha256 arm64_linux:  "4aaa4bc5c3c3950e60305fecc9c71651c5c01f37f0bc81e3ab1dcb126cd07e53",
           x86_64_linux: "b8476b70f8aa4128e838d733b88d1fc1ee803cedcb1c0ad1d439c9cd8432630f"

    url "https://download.calibre-ebook.com/#{version}/calibre-#{version}-#{arch}.txz"

    livecheck do
      url "https://calibre-ebook.com/dist/linux64"
      strategy :header_match
    end

    binary "calibre"
    binary "calibre-complete"
    binary "calibre-customize"
    binary "calibre-debug"
    binary "calibre-parallel"
    binary "calibre-server"
    binary "calibre-smtp"
    binary "calibredb"
    binary "ebook-convert"
    binary "ebook-device"
    binary "ebook-edit"
    binary "ebook-meta"
    binary "ebook-polish"
    binary "ebook-viewer"
    binary "fetch-ebook-metadata"
    binary "lrf2lrs"
    binary "lrfviewer"
    binary "lrs2lrf"
    binary "markdown-calibre"
    binary "web2disk"
    artifact "resources/images/calibre.svg",
             target: "~/.local/share/icons/hicolor/scalable/apps/calibre.svg"

    postflight_steps do
      mkdir_p ".local/share/applications", base: :home
      write_file ".local/share/applications/calibre.desktop", <<~EOS, base: :home
        [Desktop Entry]
        Version=1.0
        Type=Application
        Name=calibre
        GenericName=E-book library management
        Comment=E-books management software
        Exec={{HOMEBREW_PREFIX}}/bin/calibre --detach %U
        Icon=calibre
        Terminal=false
        Categories=Office;
        MimeType=application/epub+zip;application/x-mobipocket-ebook;application/vnd.amazon.ebook;
        StartupWMClass=calibre-gui
      EOS
    end

    uninstall_postflight_steps do
      remove ".local/share/applications/calibre.desktop", base: :home
    end

    zap trash: [
      "~/.cache/calibre",
      "~/.config/calibre",
    ]
  end

  # Do not change this URL to the GitHub repo. Releases are removed from GitHub
  # after a new release, which breaks the cask. We have accepted that downloads
  # from the homepage may be slow for some users.
  # See https://github.com/Homebrew/homebrew-cask/pull/183664
  name "calibre"
  desc "E-books management software"
  homepage "https://calibre-ebook.com/"
end
