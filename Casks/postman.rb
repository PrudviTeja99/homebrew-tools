cask "postman" do
  version "12.41.1"
  sha256 arm:          "a2625a96e63dc53346ce73f93a237ae80b5df32289ec467377dff34dcc1a0aea",
         intel:        "44c5cf2b4fb71459dfa729f9dbb72504095a2897bc78c99f7c97dbe06c73ace8",
         arm64_linux:  "f9e8fcc059bdb02cb9a3b59831bd46baa8f9905be19dcdbe8381891b86a84c76",
         x86_64_linux: "5d831e7601acc4b8c2fe01269f6433125ea62264c131b8aea1bbe81b49b9978e"

  on_macos do
    arch arm: "osx_arm64", intel: "osx64"

    url "https://dl.pstmn.io/download/version/#{version}/#{arch}"

    livecheck do
      url "https://dl.pstmn.io/api/version/latest?platform=#{arch}&channel=stable"
      strategy :json do |json|
        json["version"]
      end
    end

    depends_on macos: :monterey

    app "Postman.app"

    uninstall quit: "com.postmanlabs.mac"

    zap trash: [
          "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.postmanlabs.mac.sfl*",
          "~/Library/Application Support/com.postmanlabs.mac.ShipIt",
          "~/Library/Application Support/Postman",
          "~/Library/Caches/com.postmanlabs.mac",
          "~/Library/Caches/com.postmanlabs.mac.ShipIt",
          "~/Library/Caches/Postman",
          "~/Library/HTTPStorages/com.postmanlabs.mac",
          "~/Library/Preferences/ByHost/com.postmanlabs.mac.ShipIt.*.plist",
          "~/Library/Preferences/com.postmanlabs.mac.plist",
          "~/Library/Saved Application State/com.postmanlabs.mac.savedState",
        ],
        rmdir: "~/.postman"
  end
  on_linux do
    arch arm: "linux_arm64", intel: "linux_64"

    url "https://dl.pstmn.io/download/version/#{version}/#{arch}"

    livecheck do
      url "https://dl.pstmn.io/api/version/latest?platform=#{arch}&channel=stable"
      strategy :json do |json|
        json["version"]
      end
    end

    binary "Postman/Postman", target: "postman"
    artifact "Postman/app/resources/app/assets/icon.png",
             target: "~/.local/share/icons/hicolor/128x128/apps/postman.png"

    postflight_steps do
      mkdir_p ".local/share/applications", base: :home
      write_file ".local/share/applications/postman.desktop", <<~EOS, base: :home
        [Desktop Entry]
        Version=1.0
        Type=Application
        Name=Postman
        Comment=Collaboration platform for API development
        Exec={{HOMEBREW_PREFIX}}/bin/postman %U
        Icon=postman
        Terminal=false
        Categories=Development;WebDevelopment;
        StartupWMClass=Postman
      EOS
    end

    uninstall_postflight_steps do
      remove ".local/share/applications/postman.desktop", base: :home
    end

    zap trash: [
      "~/.config/Postman",
      "~/.postman",
    ]
  end

  name "Postman"
  desc "Collaboration platform for API development"
  homepage "https://www.postman.com/"

  auto_updates true
end
