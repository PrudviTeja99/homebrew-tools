cask "veracrypt" do
  version "1.26.31"
  sha256 arm:          "a596f2e5cd43fd8e1a343a1e85869b9d72c4244206b511724455d02297d12290",
         intel:        "a596f2e5cd43fd8e1a343a1e85869b9d72c4244206b511724455d02297d12290",
         arm64_linux:  "16ff6ace0d7e5832d066d4a6d61d961d419c24de2b1872701d9e53ca726f3350",
         x86_64_linux: "6492bc3c440102ad8788b26056503a7daeddd00f131fbbc35736618fe5aa4149"

  on_macos do
    url "https://github.com/veracrypt/VeraCrypt/releases/download/VeraCrypt_#{version}/VeraCrypt_#{version}.dmg"

    conflicts_with cask: "veracrypt-fuse-t"
    depends_on cask: "macfuse"

    pkg "VeraCrypt_Installer.pkg"

    uninstall pkgutil: "com.idrix.pkg.veracrypt"

    zap trash: [
      "~/Library/Application Support/VeraCrypt",
      "~/Library/Preferences/org.idrix.VeraCrypt.plist",
      "~/Library/Saved Application State/org.idrix.VeraCrypt.savedState",
    ]
  end
  on_linux do
    arch arm: "aarch64", intel: "x86_64"

    url "https://github.com/veracrypt/VeraCrypt/releases/download/VeraCrypt_#{version}/VeraCrypt-#{version}-#{arch}.AppImage"

    app_image "VeraCrypt-#{version}-#{arch}.AppImage", target: "veracrypt.AppImage"

    zap trash: [
      "~/.config/VeraCrypt",
      "~/.VeraCrypt",
    ]
  end

  name "VeraCrypt"
  desc "Disk encryption software focusing on security based on TrueCrypt"
  homepage "https://veracrypt.io/"

  livecheck do
    url "https://veracrypt.io/en/Downloads.html"
    regex(/href=.*?VeraCrypt[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
  end
end
