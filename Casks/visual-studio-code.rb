cask "visual-studio-code" do
  version "1.151.1"
  sha256 arm:          "c802ae7f615d363eb5c1b7e69618b8abf5d7423be6cf513966054431a018e643",
         intel:        "fefeda8bc56185c816290a444ec71713c9e3f4d1c32c609ba05a5dd73f57d1af",
         arm64_linux:  "29b3a13fb1e730602330c96406a97a3afb57f95c9ec5d20e9fb59acd4b639404",
         x86_64_linux: "c1deb877948ed2fc6245ed022871e965c75111387ca7a379006008d5386e8255"

  on_macos do
    arch arm: "darwin-arm64", intel: "darwin"

    url "https://update.code.visualstudio.com/#{version}/#{arch}/stable"

    livecheck do
      url "https://update.code.visualstudio.com/api/update/#{arch}/stable/latest"
      strategy :json do |json|
        json["productVersion"]
      end
    end

    depends_on macos: :monterey

    app "Visual Studio Code.app"
    binary "#{appdir}/Visual Studio Code.app/Contents/Resources/app/bin/code"
    binary "#{appdir}/Visual Studio Code.app/Contents/Resources/app/bin/code-tunnel"

    uninstall launchctl: "com.microsoft.VSCode.ShipIt",
              quit:      "com.microsoft.VSCode"

    zap trash: [
      "~/.vscode",
      "~/Library/Application Support/Code",
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.microsoft.vscode.sfl*",
      "~/Library/Caches/com.microsoft.VSCode",
      "~/Library/Caches/com.microsoft.VSCode.ShipIt",
      "~/Library/HTTPStorages/com.microsoft.VSCode",
      "~/Library/Preferences/ByHost/com.microsoft.VSCode.ShipIt.*.plist",
      "~/Library/Preferences/com.microsoft.VSCode.helper.plist",
      "~/Library/Preferences/com.microsoft.VSCode.plist",
      "~/Library/Saved Application State/com.microsoft.VSCode.savedState",
    ]
  end
  on_linux do
    arch arm: "linux-arm64", intel: "linux-x64"

    url "https://update.code.visualstudio.com/#{version}/#{arch}/stable"

    livecheck do
      url "https://update.code.visualstudio.com/api/update/#{arch}/stable/latest"
      strategy :json do |json|
        json["productVersion"]
      end
    end

    binary "VSCode-#{arch}/bin/code"
    binary "VSCode-#{arch}/bin/code-tunnel"
    artifact "VSCode-#{arch}/resources/app/resources/linux/code.png",
             target: "~/.local/share/icons/hicolor/512x512/apps/visual-studio-code.png"

    postflight_steps do
      mkdir_p ".local/share/applications", base: :home
      write_file ".local/share/applications/visual-studio-code.desktop", <<~EOS, base: :home
        [Desktop Entry]
        Version=1.0
        Type=Application
        Name=Visual Studio Code
        Comment=Code Editing. Redefined.
        Exec={{HOMEBREW_PREFIX}}/bin/code %F
        Icon=visual-studio-code
        Terminal=false
        Categories=TextEditor;Development;IDE;
        MimeType=application/x-code-workspace;
        StartupWMClass=Code
      EOS
    end

    uninstall_postflight_steps do
      remove ".local/share/applications/visual-studio-code.desktop", base: :home
    end

    zap trash: [
      "~/.config/Code",
      "~/.vscode",
    ]
  end

  name "Microsoft Visual Studio Code"
  name "VS Code"
  desc "Open-source code editor"
  homepage "https://code.visualstudio.com/"

  auto_updates true
end
