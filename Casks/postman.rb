cask "postman" do
  version "12.41.7"
  sha256 arm:          "6b2170e7971143481ba55aa62e9180c965acdd0e85f7ae4645f8a00eb9f63233",
         intel:        "bcdb207826f8d067dd0db3907c8ff60604ed0d3432abf5a54d9d82a26eb4d4a6",
         arm64_linux:  "6cdae25ebe1e660daf63b10e20aad69c82a70d1bb571c2588399321d3559c7d0",
         x86_64_linux: "dd4ee057735a44a69dcaa3b539a6ef615688fb178d25c07d5ef5e8cf03c2a2ee"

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
