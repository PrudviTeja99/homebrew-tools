cask "aks-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.11.0"
  sha256 arm:          "5ad7c1c77d5ac9561cda2e818ddc947964e8351481d4700da6930616377708ad",
         intel:        "6f92c1b932a1c642c0c3c5951734e912d2afd5849a19df26babe1c2ea4ec9a72",
         arm64_linux:  "2d3369853467a1c0b875c9e237feed913b6dab95bdd00e37d930c24adb309351",
         x86_64_linux: "9bbbe6206e51786344ce5dbdacfa513e79d8384e006ab2aac88e7ce4ca73cc98"

  on_macos do
    url "https://github.com/Azure/aks-desktop/releases/download/v#{version}/aks-desktop-#{version}-mac-#{arch}.dmg"

    depends_on macos: :monterey

    app "AKS desktop.app"

    uninstall quit: "com.microsoft.aks-desktop"

    zap trash: [
      "~/Library/Application Support/AKS desktop",
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.microsoft.aksdesktop.sfl*",
      "~/Library/Logs/AKS desktop",
      "~/Library/Preferences/com.microsoft.aks-desktop.plist",
      "~/Library/Preferences/com.microsoft.aksdesktop.plist",
    ]
  end
  on_linux do
    url "https://github.com/Azure/aks-desktop/releases/download/v#{version}/aks-desktop-#{version}-linux-#{arch}.tar.gz"

    binary "aks-desktop-#{version}-linux-#{arch}/aks-desktop"
    artifact "aks-desktop-#{version}-linux-#{arch}/resources/frontend/android-chrome-512x512.png",
             target: "~/.local/share/icons/hicolor/512x512/apps/aks-desktop.png"

    postflight_steps do
      mkdir_p ".local/share/applications", base: :home
      write_file ".local/share/applications/aks-desktop.desktop", <<~EOS, base: :home
        [Desktop Entry]
        Version=1.0
        Type=Application
        Name=AKS desktop
        Comment=Azure Kubernetes Service desktop application
        Exec={{HOMEBREW_PREFIX}}/bin/aks-desktop %U
        Icon=aks-desktop
        Terminal=false
        Categories=Development;
        StartupWMClass=AKS desktop
      EOS
    end

    uninstall_postflight_steps do
      remove ".local/share/applications/aks-desktop.desktop", base: :home
    end

    zap trash: [
      "~/.config/AKS desktop",
      "~/.config/AKS-Desktop",
      "~/.config/aks-desktop",
      "~/.config/Headlamp",
      "~/.pki",
    ]
  end

  name "AKS desktop"
  desc "Azure Kubernetes Service desktop application"
  homepage "https://github.com/Azure/aks-desktop"

  livecheck do
    url "https://github.com/Azure/aks-desktop"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
    strategy :github_latest
  end
end
