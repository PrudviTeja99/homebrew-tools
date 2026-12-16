cask "1password" do
  arch arm: "aarch64", intel: "x86_64"

  version "8.12.50"
  sha256 arm:          "718ad004bc9047e5f09b3e3ef0133ffb0ed0195f2504003f6324c9b80a2055f3",
         intel:        "85304bab0bd04460baf2d6084f3a7fa6db3adb96e07cb68b1675e3e1dfd6ccc3",
         arm64_linux:  "95dc0cca19394233bb3bcae51e9081f1c7fec7c7998742da8acc829cae06e95c",
         x86_64_linux: "d39d87831d254da417a82d490721df63ce6e61609c2cc56c99ca8c9eb714626f"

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

    preflight_steps do
      if_path_exists "1password-#{version}.arm64/resources/com.onepassword.OnePassword.desktop" do
        inreplace "1password-#{version}.arm64/resources/com.onepassword.OnePassword.desktop",
                  "Exec=/opt/1Password/1password %U",
                  "Exec={{HOMEBREW_PREFIX}}/bin/1password %U"
      end
      if_path_exists "1password-#{version}.x64/resources/com.onepassword.OnePassword.desktop" do
        inreplace "1password-#{version}.x64/resources/com.onepassword.OnePassword.desktop",
                  "Exec=/opt/1Password/1password %U",
                  "Exec={{HOMEBREW_PREFIX}}/bin/1password %U"
      end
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
