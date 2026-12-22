cask "session" do
  version "1.19.2"
  sha256 arm:          "6becea2d52ab3da12b564af02bada48d25d69af8c2ec35c6ec69599d03fece1c",
         intel:        "ff3892511f7fee73c4b044a9f7111aafd6d9fa2885b3c99e0397fea68ed9ecc2",
         x86_64_linux: "892554ebe75568c4be58c89366ecf1bda2e20da6f9c8ac997ed5e5947d4f349a"

  on_macos do
    arch arm: "arm64", intel: "x64"

    url "https://github.com/session-foundation/session-desktop/releases/download/v#{version}/session-desktop-mac-#{arch}-#{version}.dmg"

    depends_on macos: :ventura

    app "Session.app"

    zap trash: [
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.loki-project.messenger-desktop.sfl*",
      "~/Library/Application Support/Session",
      "~/Library/Caches/Session",
      "~/Library/Preferences/com.loki-project.messenger-desktop.plist",
      "~/Library/Saved Application State/com.loki-project.messenger-desktop.savedState",
    ]
  end
  on_linux do
    url "https://github.com/session-foundation/session-desktop/releases/download/v#{version}/session-desktop-linux-x86_64-#{version}.AppImage"

    depends_on arch: :x86_64

    app_image "session-desktop-linux-x86_64-#{version}.AppImage", target: "session.AppImage"

    zap trash: [
      "~/.cache/session",
      "~/.config/session",
    ]
  end

  name "Session"
  desc "Onion routing based messenger"
  homepage "https://getsession.org/"

  livecheck do
    url "https://github.com/session-foundation/session-desktop"
    strategy :github_latest
  end

  auto_updates true
end
