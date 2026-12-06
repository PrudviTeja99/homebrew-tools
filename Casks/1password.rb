cask "1password" do
  arch arm: "aarch64", intel: "x86_64"

  version "8.12.48"
  sha256 arm:          "c7c5f569a04873d32b741d82d010164eef5e38d0c92e20b538ddc32c96dc4ad2",
         intel:        "7f20b2ac0ae9ad37407353cbdfd3862ab4bd7ae33f1ab64fadaab02afe841fdc",
         arm64_linux:  "e5f637d13990a2d5f2abb755d872d425124f261988401fdd5299be3ad8716d9e",
         x86_64_linux: "d4a132eaa1aa1dde6d8137ccbe54f3a779bf53caa73508827e34b889d036c8e2"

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
