cask "visual-studio-code" do
  version "1.148.0"
  sha256 arm:          "5a6d11ecf8bed45860f81379bc55d1551e561c37076cb4ab8e2c562b3017e183",
         intel:        "6fbb0b8ef92530b28c8eb944fc47f129e40305b1913987af2b0e1553ca14ad6b",
         arm64_linux:  "fb3dddbe4eae3561c50c8ac13b5e99b85815b8a3e53c7212d1c8c116d0e4e97e",
         x86_64_linux: "7acdaf01a1d7a27c55828156ec3fdbe75b8e0809070fecd10de022c4982a0f16"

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
