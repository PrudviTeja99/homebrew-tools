cask "sublime-merge" do
  arch arm: "arm64", intel: "x64"

  version "2136"
  sha256 arm:          "8b08e8a15a15f680002839afc76624e1a9895515b48b8cc41867e4c292648110",
         intel:        "8b08e8a15a15f680002839afc76624e1a9895515b48b8cc41867e4c292648110",
         arm64_linux:  "62d127ce27e0abf7905adad3b69ec0ffb37c5b56cb42c62bf368ac95fd48a2a3",
         x86_64_linux: "8309dbb71776829844ce0619cd6731fc460d9e6856e4ed28ac47205994604c4d"

  on_macos do
    url "https://download.sublimetext.com/sublime_merge_build_#{version}_mac.zip"

    app "Sublime Merge.app"
    binary "#{appdir}/Sublime Merge.app/Contents/SharedSupport/bin/smerge"

    uninstall quit: "com.sublimemerge"

    zap trash: [
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.sublimemerge.sfl*",
      "~/Library/Application Support/Sublime Merge",
      "~/Library/Caches/com.sublimemerge",
      "~/Library/Caches/Sublime Merge",
      "~/Library/HTTPStorages/com.sublimemerge",
      "~/Library/Preferences/com.sublimemerge.plist",
      "~/Library/Saved Application State/com.sublimemerge.savedState",
    ]
  end
  on_linux do
    url "https://download.sublimetext.com/sublime_merge_build_#{version}_#{arch}.tar.xz"

    binary "sublime_merge/sublime_merge", target: "smerge"
    artifact "sublime_merge/sublime_merge.desktop",
             target: "~/.local/share/applications/sublime_merge.desktop"
    artifact "sublime_merge/Icon/256x256/sublime-merge.png",
             target: "~/.local/share/icons/hicolor/256x256/apps/sublime-merge.png"

    preflight_steps do
      inreplace "sublime_merge/sublime_merge.desktop", "/opt/sublime_merge/sublime_merge",
                "{{HOMEBREW_PREFIX}}/bin/smerge"
    end

    zap trash: [
      "~/.cache/sublime-merge",
      "~/.config/sublime-merge",
    ]
  end

  name "Sublime Merge"
  desc "Git client"
  homepage "https://www.sublimemerge.com/"

  livecheck do
    url "https://www.sublimemerge.com/updates/stable_update_check"
    strategy :json do |json|
      json["latest_version"]&.to_s
    end
  end

  auto_updates true
  conflicts_with cask: "sublime-merge@dev"
end
