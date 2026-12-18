cask "postman" do
  version "12.41.3"
  sha256 arm:          "ee8761435fbe1015d227eb373b537fed0ccadede667e6622a8df7eb48f08e23a",
         intel:        "2e2384249ef784c5df0c10df1da48f5ee38e7c3f0fedb2433722a313bf6901ed",
         arm64_linux:  "2a073993b01f6bd92aaced7d8c2f544dff25dbbe5eb06972d1b1e77993417b17",
         x86_64_linux: "e9abc78df4ad8c0a7f41f15a6a23881749f1d954caf254d8b7181d6a18a15e7e"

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
