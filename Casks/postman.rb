cask "postman" do
  version "12.40.1"
  sha256 arm:          "acae2993e57fd14d13ed0a7fd7bed423017bab1fb3b425b80a73a57ce0dea5ff",
         intel:        "3a30992434462f3a820ed410f2d21a8bd4ad9dcc98a6e551a4f6059412c47fe3",
         arm64_linux:  "8897e7fd2eabc4d5f697f432bc2ef3dac83eb6ceea30e5d9424b3de24c28a05d",
         x86_64_linux: "51afdffdc005506f48895a72848e62028b5914e683184dfa3e5aa4039ad1f8fe"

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
