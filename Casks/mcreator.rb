cask "mcreator" do
  version "2026.3.48716"
  sha256 arm:          "fb3aded2537384d033708d09675d0a0c349c5dccfb002ba20ffac94799243c9d",
         intel:        "fdc84b626b088372439ff4c7eb95e72050b2202f1b6bbf4a44c4cfbdd8e1d39e",
         x86_64_linux: "2cc9a710c30a39771b7854c0a99ebed62c0136a3a44ccb0640afa2dc96b744cc"

  on_macos do
    arch arm: "aarch64", intel: "64bit"

    url "https://github.com/MCreator/MCreator/releases/download/#{version}/MCreator.#{version.major_minor}.Mac.#{arch}.dmg"

    app "MCreator.app"

    uninstall quit: "net.mcreator"
  end
  on_linux do
    url "https://github.com/MCreator/MCreator/releases/download/#{version}/MCreator.#{version.major_minor}.Linux.64bit.tar.gz"

    depends_on arch: :x86_64

    binary "MCreator#{version.major_minor.delete(".")}/mcreator.sh", target: "mcreator"
    artifact "MCreator#{version.major_minor.delete(".")}/icon.png",
             target: "~/.local/share/icons/hicolor/256x256/apps/mcreator.png"

    postflight_steps do
      mkdir_p ".local/share/applications", base: :home
      write_file ".local/share/applications/mcreator.desktop", <<~EOS, base: :home
        [Desktop Entry]
        Version=1.0
        Type=Application
        Name=MCreator
        Comment=Software used to make Minecraft Java Edition mods
        Exec={{HOMEBREW_PREFIX}}/bin/mcreator %U
        Icon=mcreator
        Terminal=false
        Categories=Development;Game;
        StartupWMClass=MCreator
      EOS
    end

    uninstall_postflight_steps do
      remove ".local/share/applications/mcreator.desktop", base: :home
    end
  end

  name "MCreator"
  desc "Software used to make Minecraft Java Edition mods"
  homepage "https://mcreator.net/"

  livecheck do
    url "https://github.com/MCreator/MCreator"
    strategy :github_latest
  end

  zap trash: "~/.mcreator"
end
