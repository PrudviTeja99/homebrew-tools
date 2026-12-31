cask "windsurf" do
  version "3.16.16,37875ab7ce1e905092aec1eeb40198d22417fee3-7b0d0aa80610ce183564bd66dae8cdc3"
  sha256 arm:          "fab90c60696c5d6a9b2359b817a2d9ea70d9dc305df470b5d3b35e4e900d1770",
         intel:        "d76a1f195755c5ab17732c37dfba745255638d967416ce7bc3ac24da617f3ad3",
         x86_64_linux: "93be2354678d65edafc7f21e4477e6b615bd2b2e0f638f01c981dffc8f5ec383"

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
