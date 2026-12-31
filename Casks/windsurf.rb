cask "windsurf" do
  version "3.18.13,ff4183aacc5a3ecc18c8e9f9a1e94136878b822a-960dfbb97cdd712c2dc19fc0635548f3"
  sha256 arm:          "dc6729c3248df9ac6f9f61bb671132e9b24437f18067ee7da5368ddfa60a7cbe",
         intel:        "c70399c2e1dd72fe836939d6e3df8ba0cc27d5c56ac96e8124918cf95da1b614",
         x86_64_linux: "8a15acfd0e92d156363262cac0df7b34354f573604e533612acd67f59a46ecb9"

  on_macos do
    arch arm: "arm64", intel: "x64"

    url "https://windsurf-stable.codeiumdata.com/darwin-#{arch}/stable/#{version.csv.second}/Devin-darwin-#{arch}-#{version.csv.first}.zip"

    depends_on macos: :monterey

    app "Devin.app"
    binary "#{appdir}/Devin.app/Contents/Resources/app/bin/devin-desktop"

    uninstall quit: "com.exafunction.windsurf"

    zap trash: [
      "~/.devin",
      "~/.windsurf",
      "~/Library/Application Support/Devin",
      "~/Library/Application Support/Windsurf",
      "~/Library/Caches/com.exafunction.windsurf",
      "~/Library/HTTPStorages/com.exafunction.windsurf",
      "~/Library/Preferences/com.exafunction.windsurf.plist",
      "~/Library/Saved Application State/com.exafunction.windsurf.savedState",
    ]
  end
  on_linux do
    url "https://windsurf-stable.codeiumdata.com/linux-x64/stable/#{version.csv.second}/Devin-linux-x64-#{version.csv.first}.tar.gz"

    depends_on arch: :x86_64

    binary "Devin/bin/devin-desktop"
    artifact "Devin/resources/app/resources/linux/code.png",
             target: "~/.local/share/icons/hicolor/512x512/apps/windsurf.png"

    postflight_steps do
      mkdir_p ".local/share/applications", base: :home
      write_file ".local/share/applications/windsurf.desktop", <<~EOS, base: :home
        [Desktop Entry]
        Version=1.0
        Type=Application
        Name=Windsurf
        Comment=Agentic IDE powered by AI Flow
        Exec={{HOMEBREW_PREFIX}}/bin/devin-desktop %F
        Icon=windsurf
        Terminal=false
        Categories=TextEditor;Development;IDE;
        StartupWMClass=Devin
      EOS
    end

    uninstall_postflight_steps do
      remove ".local/share/applications/windsurf.desktop", base: :home
    end

    zap trash: [
      "~/.config/Devin",
      "~/.config/Windsurf",
      "~/.devin",
      "~/.windsurf",
    ]
  end

  name "Windsurf"
  name "Devin"
  desc "Agentic IDE powered by AI Flow"
  homepage "https://windsurf.com/"

  livecheck do
    url "https://windsurf-stable.codeium.com/api/update/darwin-arm64/stable/latest"
    strategy :json do |json|
      match = json["url"]&.match(%r{/([^/]+)/Devin-[^/]+-(\d+(?:\.\d+)+)\.}i)
      next if match.blank?

      "#{match[2]},#{match[1]}"
    end
  end

  auto_updates true
end
