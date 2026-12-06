cask "discord" do
  on_macos do
    version "0.0.425"
    sha256 "771f23f0f5e9c79560e61c991b75f313c05ecf3f7c923518acf0d4c0775f3e6e"

    url "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/#{version}/Discord.dmg"

    livecheck do
      url "https://updates.discord.com/distributions/app/manifests/latest?channel=stable&platform=osx&arch=x64"
      strategy :json do |json|
        json.dig("full", "host_version")&.join(".")
      end
    end

    depends_on macos: :ventura

    app "Discord.app"

    uninstall launchctl: "com.discord.discord.ShipIt",
              quit:      [
                "com.hnc.Discord",
                "com.hnc.Discord.helper.Plugin",
                "com.hnc.Discord.helper.Renderer",
              ]

    zap trash: [
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.hnc.discord.sfl*",
      "~/Library/Application Support/discord",
      "~/Library/Caches/com.hnc.Discord",
      "~/Library/Caches/com.hnc.Discord.ShipIt",
      "~/Library/Cookies/com.hnc.Discord.binarycookies",
      "~/Library/HTTPStorages/com.hnc.Discord",
      "~/Library/HTTPStorages/com.hnc.Discord.binarycookies",
      "~/Library/Preferences/ByHost/com.discord.discord.ShipIt.*.plist",
      "~/Library/Preferences/com.hnc.Discord.helper.plist",
      "~/Library/Preferences/com.hnc.Discord.plist",
      "~/Library/Saved Application State/com.hnc.Discord.savedState",
    ]
  end
  on_linux do
    version "1.0.172"
    sha256 "e789b06e66d46fff60157a780f696cf3335fb08729fba78c3357506cd36889c8"

    url "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/#{version}/Discord.tar.gz"

    livecheck do
      url "https://updates.discord.com/distributions/app/manifests/latest?channel=stable&platform=linux&arch=x64"
      strategy :json do |json|
        json.dig("full", "host_version")&.join(".")
      end
    end

    depends_on arch: :x86_64

    binary "Discord/Discord", target: "discord"
    artifact "Discord/discord.desktop",
             target: "~/.local/share/applications/discord.desktop"
    artifact "Discord/discord.png",
             target: "~/.local/share/icons/hicolor/256x256/apps/discord.png"

    preflight_steps do
      inreplace "Discord/discord.desktop", "/usr/bin/discord",
                "{{HOMEBREW_PREFIX}}/bin/discord"
      inreplace "Discord/discord.desktop", "Path=/usr/bin",
                "Path={{HOMEBREW_PREFIX}}/bin"
    end

    zap trash: "~/.config/discord"
  end

  name "Discord"
  desc "Voice and text chat software"
  homepage "https://discord.com/"

  auto_updates true
end
