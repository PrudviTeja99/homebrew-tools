cask "bespoke" do
  version "1.3.0"
  sha256 arm:          "f31f37593fb4e1981701775be8bc1b700608d1ce3ddbdc4da336615d5eff79b6",
         intel:        "f31f37593fb4e1981701775be8bc1b700608d1ce3ddbdc4da336615d5eff79b6",
         x86_64_linux: "7c68c2926f6c36f868c09c314031160b3cdad21a1c40569f72e95e3c917d62af"

  on_macos do
    url "https://github.com/BespokeSynth/BespokeSynth/releases/download/v#{version}/BespokeSynth-Mac-#{version.dots_to_underscores}.dmg"

    app "BespokeSynth.app"

    zap trash: [
      "~/Library/Caches/com.ryanchallinor.bespokesynth",
      "~/Library/Preferences/com.ryanchallinor.bespokesynth.plist",
      "~/Library/Saved Application State/com.ryanchallinor.bespokesynth.savedState",
    ]
  end
  on_linux do
    url "https://github.com/BespokeSynth/BespokeSynth/releases/download/v#{version}/BespokeSynth-Linux-#{version.dots_to_underscores}.tar.gz"

    depends_on arch: :x86_64

    binary "build/Source/BespokeSynth_artefacts/Release/BespokeSynth", target: "bespoke"

    postflight_steps do
      mkdir_p ".local/share/applications", base: :home
      mkdir_p ".local/share/icons/hicolor/256x256/apps", base: :home
      if_path_exists(
        "{{HOMEBREW_PREFIX}}/Homebrew/Library/Taps/prudviteja99/homebrew-tools/icons/bespoke.png",
      ) do
        copy "{{HOMEBREW_PREFIX}}/Homebrew/Library/Taps/prudviteja99/homebrew-tools/icons/bespoke.png",
             ".local/share/icons/hicolor/256x256/apps/bespoke.png",
             target_base: :home
      end
      write_file ".local/share/applications/bespoke.desktop", <<~EOS, base: :home
        [Desktop Entry]
        Version=1.0
        Type=Application
        Name=Bespoke Synth
        Comment=Software modular synth
        Exec={{HOMEBREW_PREFIX}}/bin/bespoke %U
        Icon=bespoke
        Terminal=false
        Categories=AudioVideo;Audio;Music;
        StartupWMClass=BespokeSynth
      EOS
    end

    uninstall_postflight_steps do
      remove ".local/share/applications/bespoke.desktop", base: :home
      remove ".local/share/icons/hicolor/256x256/apps/bespoke.png", base: :home
    end

    zap trash: "~/.config/BespokeSynth"
  end

  name "Bespoke Synth"
  desc "Software modular synth"
  homepage "https://www.bespokesynth.com/"

  livecheck do
    url "https://github.com/BespokeSynth/BespokeSynth"
    strategy :github_latest
  end
end
