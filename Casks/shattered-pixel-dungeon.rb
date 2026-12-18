cask "shattered-pixel-dungeon" do
  version "4.0.4"
  sha256 arm:          "64234a9649ca697bd3040e3f73eb39f7f910fddd82b2cd3915d08cb4516a0b30",
         intel:        "64234a9649ca697bd3040e3f73eb39f7f910fddd82b2cd3915d08cb4516a0b30",
         x86_64_linux: "4c3e44bb89b8b9d4f6893492407df71d91ec616a2bac24c01dfe13e11491c34f"

  on_macos do
    url "https://github.com/00-Evan/shattered-pixel-dungeon/releases/download/v#{version}/ShatteredPD-v#{version}-macOS.zip"

    app "Shattered Pixel Dungeon.app"

    uninstall quit: "com.shatteredpixel.shatteredpixeldungeon.apple"

    zap trash: [
      "~/Library/Application Support/Shattered Pixel Dungeon",
      "~/Library/Saved Application State/com.shatteredpixel.shatteredpixeldungeon.apple.savedState",
    ]

    caveats do
      requires_rosetta
    end
  end
  on_linux do
    url "https://github.com/00-Evan/shattered-pixel-dungeon/releases/download/v#{version}/ShatteredPD-v#{version}-Linux.zip"

    depends_on arch: :x86_64

    binary "bin/Shattered Pixel Dungeon", target: "shattered-pixel-dungeon"
    artifact "lib/Shattered Pixel Dungeon.png",
             target: "~/.local/share/icons/hicolor/256x256/apps/shattered-pixel-dungeon.png"

    postflight_steps do
      mkdir_p ".local/share/applications", base: :home
      write_file ".local/share/applications/shattered-pixel-dungeon.desktop", <<~EOS, base: :home
        [Desktop Entry]
        Version=1.0
        Type=Application
        Name=Shattered Pixel Dungeon
        Comment=Traditional roguelike dungeon crawler
        Exec={{HOMEBREW_PREFIX}}/bin/shattered-pixel-dungeon
        Icon=shattered-pixel-dungeon
        Terminal=false
        Categories=Game;RolePlaying;
        StartupWMClass=Shattered Pixel Dungeon
      EOS
    end

    uninstall_postflight_steps do
      remove ".local/share/applications/shattered-pixel-dungeon.desktop", base: :home
    end

    zap trash: "~/.local/share/.shatteredpixel"
  end

  name "Shattered Pixel Dungeon"
  desc "Traditional roguelike dungeon crawler with randomised levels, enemies and items"
  homepage "https://shatteredpixel.com/shatteredpd"

  livecheck do
    url "https://github.com/00-Evan/shattered-pixel-dungeon"
    strategy :github_latest
  end

  auto_updates true
end
