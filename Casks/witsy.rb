cask "witsy" do
  version "3.5.2"
  sha256 arm:          "e9c8e371362c43b41812b17f7280807a5feb3cb9a4829ca0909824639ca23205",
         intel:        "fb9d62c2e050e7969ef3bc535eb4ce02239174667b2eb174e8038eb2f0b29d5a",
         x86_64_linux: "81b0a0bb6640edf15212e8699ad713702c2d576fd04dc5643326040d6fec7b45"

  on_macos do
    arch arm: "arm64", intel: "x64"

    url "https://github.com/Kochava-Studios/witsy/releases/download/v#{version}/Witsy-#{version}-darwin-#{arch}.dmg"

    depends_on macos: :monterey

    app "Witsy.app"

    zap trash: [
      "~/Library/Application Support/Witsy",
      "~/Library/Logs/Witsy",
    ]
  end
  on_linux do
    url "https://github.com/Kochava-Studios/witsy/releases/download/v#{version}/Witsy-#{version}-linux-x64.zip"

    depends_on arch: :x86_64

    binary "Witsy-linux-x64/witsy"

    postflight_steps do
      mkdir_p ".local/share/applications", base: :home
      mkdir_p ".local/share/icons/hicolor/256x256/apps", base: :home
      if_path_exists(
        "{{HOMEBREW_PREFIX}}/Homebrew/Library/Taps/prudviteja99/homebrew-tools/icons/witsy.png",
      ) do
        copy "{{HOMEBREW_PREFIX}}/Homebrew/Library/Taps/prudviteja99/homebrew-tools/icons/witsy.png",
             ".local/share/icons/hicolor/256x256/apps/witsy.png",
             target_base: :home
      end
      write_file ".local/share/applications/witsy.desktop", <<~EOS, base: :home
        [Desktop Entry]
        Version=1.0
        Type=Application
        Name=Witsy
        Comment=BYOK (Bring Your Own Keys) AI assistant
        Exec={{HOMEBREW_PREFIX}}/bin/witsy %U
        Icon=witsy
        Terminal=false
        Categories=Utility;Development;
        StartupWMClass=Witsy
      EOS
    end

    uninstall_postflight_steps do
      remove ".local/share/applications/witsy.desktop", base: :home
      remove ".local/share/icons/hicolor/256x256/apps/witsy.png", base: :home
    end

    zap trash: [
      "~/.config/Witsy",
      "~/.pki",
    ]
  end

  name "Witsy"
  desc "BYOK (Bring Your Own Keys) AI assistant"
  homepage "https://witsyai.com/"

  livecheck do
    url "https://github.com/Kochava-Studios/witsy"
    strategy :github_latest
  end

  auto_updates true
end
