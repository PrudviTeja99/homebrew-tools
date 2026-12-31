cask "calibre" do
  on_macos do
    on_ventura :or_older do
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

      livecheck do
        skip "Legacy version"
      end
    end

    on_sonoma :or_newer do
      version "9.21.0"
      sha256 "43e5f3991a8800ad390463b479c3162334d1ccb895ae9276fe92d2f2b715c59e"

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

    version "9.21.0"
    sha256 arm64_linux:  "903d7b97ae6eadb3a052139f12aac5747a2f20a28a0cf5a4c1eb106a1a46c4ba",
           x86_64_linux: "170e9d92f522a9fa0f9d4f66598d0431ebf5fed81c4874131117d132f2d470de"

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
