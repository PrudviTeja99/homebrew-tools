cask "discord" do
  on_macos do
    version "0.0.427"
    sha256 "f1461087c93470f38c805d0c3c8af0398ab3f0320924d77b479ed3977239d706"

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
    version "1.0.174"
    sha256 "7cb5d32427b57c854e2206ce1659c3e93c71249ea86026700ce5e168f780a281"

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
