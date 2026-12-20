cask "mcreator" do
  version "2026.3.51715"
  sha256 arm:          "183629e06cca499f775f0bc35ecf994dffde2f2627f396e62679660c472a85ca",
         intel:        "1beb190a8b800d85b724511226e1b6d0f4904540612a9f228a5f0c1459d6af7b",
         x86_64_linux: "2ddc83d415fa92613f99d8726ca814df51c70a397fec060f3acdbbb2edd74bc1"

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
