cask "1password" do
  arch arm: "aarch64", intel: "x86_64"

  version "8.12.46"
  sha256 arm:          "7f44eecae6a52409748ba5ed6b94d6b383949f628e2cccd3d1e4798fa30461fc",
         intel:        "85eb8534b268c12968bc1aebe747fe86aba0ee07e2ac1d591166d64ec66dd745",
         arm64_linux:  "ffbbe4f57b0875ce473c85c576a1ecf0f566e9d6405404c9863e3eafb5af5e4c",
         x86_64_linux: "94a365a392542463056c15a0731fa8548c410e516bbe02e599b79bd37f9b1bc9"

  on_macos do
    url "https://downloads.1password.com/mac/1Password-#{version}-#{arch}.zip"

    depends_on macos: :monterey

    app "1Password.app"

    uninstall launchctl: [
                "2BUA8C4S2C.com.1password.browser-helper",
                "com.1password.1password-launcher",
              ],
              quit:      "com.1password.1password"

    zap trash: [
      "~/Library/Application Scripts/2BUA8C4S2C.com.1password*",
      "~/Library/Application Scripts/2BUA8C4S2C.com.agilebits",
      "~/Library/Application Scripts/com.1password.1password-launcher",
      "~/Library/Application Scripts/com.1password.browser-support",
      "~/Library/Application Support/1Password",
      "~/Library/Application Support/Arc/User Data/NativeMessagingHosts/com.1password.1password.json",
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.1password.1password.sfl*",
      "~/Library/Application Support/CrashReporter/1Password*",
      "~/Library/Application Support/Google/Chrome Beta/NativeMessagingHosts/com.1password.1password.json",
      "~/Library/Application Support/Google/Chrome Canary/NativeMessagingHosts/com.1password.1password.json",
      "~/Library/Application Support/Google/Chrome Dev/NativeMessagingHosts/com.1password.1password.json",
      "~/Library/Application Support/Google/Chrome/NativeMessagingHosts/com.1password.1password.json",
      "~/Library/Application Support/Microsoft Edge Beta/NativeMessagingHosts/com.1password.1password.json",
      "~/Library/Application Support/Microsoft Edge Canary/NativeMessagingHosts/com.1password.1password.json",
      "~/Library/Application Support/Microsoft Edge Dev/NativeMessagingHosts/com.1password.1password.json",
      "~/Library/Application Support/Microsoft Edge/NativeMessagingHosts/com.1password.1password.json",
      "~/Library/Application Support/Mozilla/NativeMessagingHosts/com.1password.1password.json",
      "~/Library/Application Support/Vivaldi/NativeMessagingHosts/com.1password.1password.json",
      "~/Library/Containers/2BUA8C4S2C.com.1password.browser-helper",
      "~/Library/Containers/com.1password.1password*",
      "~/Library/Containers/com.1password.browser-support",
      "~/Library/Group Containers/2BUA8C4S2C.com.1password",
      "~/Library/Group Containers/2BUA8C4S2C.com.agilebits",
      "~/Library/Logs/1Password",
      "~/Library/Preferences/com.1password.1password.plist",
      "~/Library/Preferences/group.com.1password.plist",
      "~/Library/Saved Application State/com.1password.1password.savedState",
    ]
  end
  on_linux do
    linux_arch = on_arch_conditional arm: "arm64", intel: "x64"

    url "https://downloads.1password.com/linux/tar/stable/#{arch}/1password-#{version}.#{linux_arch}.tar.gz"

    binary "1password-#{version}.#{linux_arch}/1password"
    artifact "1password-#{version}.#{linux_arch}/resources/icons/hicolor/256x256/apps/1password.png",
             target: "~/.local/share/icons/hicolor/256x256/apps/1password.png"
    artifact "1password-#{version}.#{linux_arch}/resources/com.onepassword.OnePassword.desktop",
             target: "~/.local/share/applications/com.onepassword.OnePassword.desktop"

    postflight_steps do
      inreplace ".local/share/applications/com.onepassword.OnePassword.desktop",
                "Exec=/opt/1Password/1password %U",
                "Exec={{HOMEBREW_PREFIX}}/bin/1password %U",
                base: :home
    end

    zap trash: [
      "~/.cache/1password",
      "~/.config/1Password",
    ]
  end

  name "1Password"
  desc "Password manager that keeps all passwords secure behind one password"
  homepage "https://1password.com/"

  livecheck do
    url "https://app-updates.agilebits.com/check/2/99/#{arch}/OPM#{version.major}/en/0/A1/N"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  conflicts_with cask: [
    "1password@beta",
    "1password@nightly",
  ]
end
