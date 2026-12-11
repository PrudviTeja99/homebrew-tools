cask "postman" do
  version "12.40.4"
  sha256 arm:          "f099ac32f0803709a3f1929a19d788778446bc499b8910edbf3a8d81fb1bd305",
         intel:        "4869fbce02d2a8b8e37de1f4ed93b3e3dfa40ebff5eeed6912f6466e53dbd602",
         arm64_linux:  "3848b98810618a60c9fb7187c182dc47c0bd7d60d903b46b33500db9726739e2",
         x86_64_linux: "29962061a4823dd8c81601c17030c91509951fa1be4ed4879357dfa2b4b61470"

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
