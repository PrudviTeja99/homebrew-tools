cask "modrinth" do
  version "0.24.2"
  sha256 arm:          "8b1f1456e49a903c2c997e28915a3a1e9f3f3d0035f41baef77cdee131e516d5",
         intel:        "8b1f1456e49a903c2c997e28915a3a1e9f3f3d0035f41baef77cdee131e516d5",
         arm64_linux:  "1ab833df0147891cbf59e468e3db1ad72b9e6a4aad822b08a40ff54f983dba72",
         x86_64_linux: "0ac42e9dea085195f4e66c07e468d88a594d8e9b1421a9d03e5b7e3766225f7b"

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
