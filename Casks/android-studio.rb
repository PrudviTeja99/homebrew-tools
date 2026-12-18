cask "android-studio" do
  arch arm: "mac_arm", intel: "mac"

  version "2026.2.3.7,rabbit3-patch1"
  sha256 arm:          "5c469a647c1e686c241e217faa71cec68c2b84b2755697cc9d2016c2f910bc43",
         intel:        "37d8a6aad2b2908e6a40b3971486891542bbdd08139bda05e1ced192dbae66c8",
         x86_64_linux: "f2f7667e61226e0550d41f3382cd3da68774464b99146d5daa2e744bfda9cad9"

  version_suffix = "-#{version.csv.second}" if version.csv.second

  on_macos do
    url "https://edgedl.me.gvt1.com/android/studio/install/#{version.csv.first}/android-studio#{version_suffix}-#{arch}.dmg"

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

  livecheck do
    url :homepage
    regex(%r{href=.*?/v?(\d+(?:\.\d+)+)/android[._-]studio(?:[._-]([^"' >]+))?[._-]#{arch}\.dmg}i)
    strategy :page_match do |page, regex|
      page.scan(regex).map do |match|
        match.values_at(0, 1).compact_blank.join(",")
      end
    end
  end

  auto_updates true
end
