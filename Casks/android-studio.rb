cask "android-studio" do
  arch arm: "mac_arm", intel: "mac"

  version "2026.2.2.11,rabbit2-patch3"
  sha256 arm:          "6ecbca33a56c5af0916ddaf2e8cfc9aac9fd28fdae30ec7c5f5ad01944b73956",
         intel:        "49128aeb9b122a8a3ebbb2bb10ce5072146f3df8769a7f1a02f56ef9b1d24da0",
         x86_64_linux: "1c7ccf6dbb0ac6376e3b15e536096f1878621b4b5586d81e22510cd835f1438d"

  version_suffix = "-#{version.csv.second}" if version.csv.second

  on_macos do
    url "https://edgedl.me.gvt1.com/android/studio/install/#{version.csv.first}/android-studio#{version_suffix}-#{arch}.dmg"

    livecheck do
      url :homepage
      regex(%r{href=.*?/v?(\d+(?:\.\d+)+)/android[._-]studio(?:[._-]([^"' >]+))?[._-]#{arch}\.dmg}i)
      strategy :page_match do |page, regex|
        page.scan(regex).map do |match|
          match.values_at(0, 1).compact_blank.join(",")
        end
      end
    end

    app "Android Studio.app"
    binary "#{appdir}/Android Studio.app/Contents/MacOS/studio"

    uninstall quit: "com.google.android.studio"

    zap trash: [
          "~/.android",
          "~/Library/Android/sdk",
          "~/Library/Application Support/Google/AndroidStudio#{version.major_minor}",
          "~/Library/Caches/Google/AndroidStudio#{version.major_minor}",
          "~/Library/Logs/Google/AndroidStudio#{version.major_minor}",
          "~/Library/Preferences/com.android.Emulator.plist",
          "~/Library/Preferences/com.google.android.studio.plist",
          "~/Library/Saved Application State/com.google.android.studio.savedState",
        ],
        rmdir: [
          "~/AndroidStudioProjects",
          "~/Library/Android",
        ]
  end
  on_linux do
    url "https://edgedl.me.gvt1.com/android/studio/ide-zips/#{version.csv.first}/android-studio#{version_suffix}-linux.tar.gz"

    livecheck do
      url :homepage
      regex(%r{href=.*?/v?(\d+(?:\.\d+)+)/android[._-]studio(?:[._-]([^"' >]+))?[._-]linux\.tar\.gz}i)
      strategy :page_match do |page, regex|
        page.scan(regex).map do |match|
          match.values_at(0, 1).compact_blank.join(",")
        end
      end
    end

    depends_on arch: :x86_64

    binary "android-studio/bin/studio"
    artifact "android-studio/bin/studio.svg",
             target: "~/.local/share/icons/hicolor/scalable/apps/android-studio.svg"

    postflight_steps do
      mkdir_p ".local/share/applications", base: :home
      write_file ".local/share/applications/android-studio.desktop", <<~EOS, base: :home
        [Desktop Entry]
        Version=1.0
        Type=Application
        Name=Android Studio
        Comment=Tools for building Android applications
        Exec={{HOMEBREW_PREFIX}}/bin/studio %u
        Icon=android-studio
        Terminal=false
        Categories=Development;IDE;
        StartupWMClass=jetbrains-studio
      EOS
    end

    uninstall_postflight_steps do
      remove ".local/share/applications/android-studio.desktop", base: :home
    end

    zap trash: [
      "~/.android",
      "~/.cache/Google/AndroidStudio#{version.major_minor}",
      "~/.config/Google/AndroidStudio#{version.major_minor}",
      "~/.local/share/Google/AndroidStudio#{version.major_minor}",
    ]
  end

  name "Android Studio"
  desc "Tools for building Android applications"
  homepage "https://developer.android.com/studio/"

  auto_updates true
end
