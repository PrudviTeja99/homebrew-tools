cask "modrinth" do
  version "0.24.1"
  sha256 arm:          "8e1021fad8df338a9ab96487caba7112fe8b0d883ff5076561b193af4dd9be9a",
         intel:        "8e1021fad8df338a9ab96487caba7112fe8b0d883ff5076561b193af4dd9be9a",
         arm64_linux:  "9413d0a0e714714a755d0e4021b6accfd65b95439e1fb8e393cd8e5f36a667af",
         x86_64_linux: "4a682573b9f9843c42fd5aa6f8c3506a5874147ceed58fc066877946c304f90e"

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
