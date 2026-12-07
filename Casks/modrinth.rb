cask "modrinth" do
  version "0.24.0"
  sha256 arm:          "a42f9596b5b9c07854effbfe4b15560d5d8435a25a2c92359ad3c050ff1c75a3",
         intel:        "a42f9596b5b9c07854effbfe4b15560d5d8435a25a2c92359ad3c050ff1c75a3",
         arm64_linux:  "36bd513ff91a2f92fd7d80578d342b997ff581520eaa51514ea601475bd6911c",
         x86_64_linux: "0a3cdee92929627ab2c2dde0b4c341b08689f4ceda40f2d08e72d969c2d3435b"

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
