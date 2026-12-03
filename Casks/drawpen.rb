cask "drawpen" do
  version "0.0.64"
  sha256 arm:          "aaeb233b38ddd376144f204378c5dad806ef418b0042a6590d81b1da7140709d",
         intel:        "eccc5423406e57df503e9be4a58423c922ac9094fb4a2b2bf18440efae26ae9d",
         x86_64_linux: "299b2981ebb0d5f6cc3853fc6f18bbf6215ac21b61f178fceba5dc3ff5a31772"

  on_macos do
    arch arm: "arm64", intel: "x64"

    url "https://github.com/DmytroVasin/DrawPen/releases/download/v#{version}/DrawPen-#{version}-#{arch}.dmg"

    depends_on macos: :ventura

    app "DrawPen.app"

    zap trash: [
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/dmytro.vasin.drawpen.sfl*",
      "~/Library/Application Support/DrawPen",
      "~/Library/Caches/dmytro.vasin.drawpen*",
      "~/Library/HTTPStorages/dmytro.vasin.drawpen",
      "~/Library/Logs/DrawPen",
      "~/Library/Preferences/*drawpen*.plist",
      "~/Library/Saved Application State/*DrawPen*.savedState",
    ]
  end
  on_linux do
    url "https://github.com/DmytroVasin/DrawPen/releases/download/v#{version}/DrawPen-linux-x64-#{version}.zip"

    depends_on arch: :x86_64

    binary "DrawPen-linux-x64/drawpen"

    postflight_steps do
      mkdir_p ".local/share/applications", base: :home
      mkdir_p ".local/share/icons/hicolor/256x256/apps", base: :home
      if_path_exists(
        "{{HOMEBREW_PREFIX}}/Homebrew/Library/Taps/prudviteja99/homebrew-tools/icons/drawpen.png",
      ) do
        copy "{{HOMEBREW_PREFIX}}/Homebrew/Library/Taps/prudviteja99/homebrew-tools/icons/drawpen.png",
             ".local/share/icons/hicolor/256x256/apps/drawpen.png",
             target_base: :home
      end
      write_file ".local/share/applications/drawpen.desktop", <<~EOS, base: :home
        [Desktop Entry]
        Version=1.0
        Type=Application
        Name=DrawPen
        Comment=Screen annotation tool
        Exec={{HOMEBREW_PREFIX}}/bin/drawpen %U
        Icon=drawpen
        Terminal=false
        Categories=Graphics;Utility;
        StartupWMClass=DrawPen
      EOS
    end

    uninstall_postflight_steps do
      remove ".local/share/applications/drawpen.desktop", base: :home
      remove ".local/share/icons/hicolor/256x256/apps/drawpen.png", base: :home
    end

    zap trash: "~/.config/DrawPen"
  end

  name "DrawPen"
  desc "Screen annotation tool"
  homepage "https://github.com/DmytroVasin/DrawPen"

  livecheck do
    url "https://github.com/DmytroVasin/DrawPen"
    strategy :github_latest
  end

  auto_updates true
end
