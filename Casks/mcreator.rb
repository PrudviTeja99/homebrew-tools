cask "mcreator" do
  version "2026.3.49611"
  sha256 arm:          "3f8e915eb7d5e1a138e0841358fedba8078193d67b8f17164a7d2da52cbaef1f",
         intel:        "2bcf3039af21356d818ddf699f932577e6a9764e82da0f233c0f7ed9c86763ac",
         x86_64_linux: "1e8132c1c4a0958fb1c3482e926adb73b6ad576e728a3956b6baf4448339db4f"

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
