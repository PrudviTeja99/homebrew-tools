cask "modrinth" do
  version "0.25.1"
  sha256 arm:          "c774a276b63385e77ba914ed9c2ad213d654881892a57b0895eed86841c31bc9",
         intel:        "c774a276b63385e77ba914ed9c2ad213d654881892a57b0895eed86841c31bc9",
         arm64_linux:  "0dbe56ff435f89edcd4611b2cfb11b92e55fc5fdca3ad02cba9b96e9c368414b",
         x86_64_linux: "0893fdc9717f17104ec217e344418e8565a5d9d7447e3ca75aa21f211a98bd3f"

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
