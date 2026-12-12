cask "drawpen" do
  version "0.0.65"
  sha256 arm:          "619a06d882d34211f3bcee16efaddef4aae6dea82c48ac217478227fc3f13cd1",
         intel:        "619d0bc08d8c543e002e1c0eec562be5141905d6c8aeb99d91d379ca2149130e",
         x86_64_linux: "55ad1ed030e47024cd76fdef21f143aa5c4b1b38ee173053547f8f3751f05e0e"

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
