cask "modrinth" do
  version "0.25.0"
  sha256 arm:          "cfe34e4f0fb30bb67afd6520d2925d7fd074b0c48be6ee84e7be9100c60bed6c",
         intel:        "cfe34e4f0fb30bb67afd6520d2925d7fd074b0c48be6ee84e7be9100c60bed6c",
         arm64_linux:  "2d687850f6a293b497e29ed81f508fb1db155bf9a95f104177c888ae955da3cb",
         x86_64_linux: "91d57fa82454e61536903dba32de6bc7432b7a9affbb972c5c7aa2a7c71ab9e1"

  on_macos do
    url "https://launcher-files.modrinth.com/versions/#{version}/macos/Modrinth%20App_#{version}_universal.dmg"

    app "Modrinth App.app"

    uninstall quit: "com.modrinth.theseus"

    zap trash: [
      "~/Library/Application Support/com.modrinth.theseus",
      "~/Library/Application Support/ModrinthApp",
      "~/Library/Caches/com.modrinth.theseus",
      "~/Library/Caches/ModrinthApp",
      "~/Library/HTTPStorages/ModrinthApp.binarycookies",
      "~/Library/Saved Application State/com.modrinth.theseus.savedState",
      "~/Library/WebKit/com.modrinth.theseus",
      "~/Library/WebKit/ModrinthApp",
    ]
  end
  on_linux do
    arch arm: "aarch64", intel: "amd64"

    url "https://launcher-files.modrinth.com/versions/#{version}/linux/Modrinth%20App_#{version}_#{arch}.AppImage"

    app_image "Modrinth App_#{version}_#{arch}.AppImage", target: "modrinth.AppImage"

    zap trash: [
      "~/.cache/modrinth",
      "~/.config/com.modrinth.theseus",
      "~/.config/ModrinthApp",
      "~/.local/share/com.modrinth.theseus",
    ]
  end

  name "Modrinth App"
  desc "Minecraft modding platform"
  homepage "https://modrinth.com/"

  livecheck do
    url "https://launcher-files.modrinth.com/updates.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
end
