cask "sublime-text" do
  arch arm: "arm64", intel: "x64"

  # NOTE: The first digit of the build number is the major version.
  version "4215"
  sha256 arm:          "a0263f36660f13981bb25b05e968681429ce5f67134876cd9032ffa82e1904d5",
         intel:        "a0263f36660f13981bb25b05e968681429ce5f67134876cd9032ffa82e1904d5",
         arm64_linux:  "d314665a4272f33551503432372a34516dbb5a9a12dce2a47042c1942f66ee79",
         x86_64_linux: "c153f418d3ab26b90ecce8c02a82e4e961025ed7a65f7e25060a5457d43e88d9"

  on_macos do
    url "https://download.sublimetext.com/sublime_text_build_#{version}_mac.zip"

    app "Sublime Text.app"
    binary "#{appdir}/Sublime Text.app/Contents/SharedSupport/bin/subl"

    uninstall quit: "com.sublimetext.#{version[0]}"

    # Sublime Text 4 uses `Sublime Text 3` and `com.sublimetext.3` dirs if they exist
    # Otherwise, it creates `Sublime Text` and `com.sublimetext.4`
    # More info: https://www.sublimetext.com/docs/side_by_side.html
    zap trash: [
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.sublimetext.#{version[0]}.sfl*",
      "~/Library/Application Support/Sublime Text (Safe Mode)",
      "~/Library/Application Support/Sublime Text 3",
      "~/Library/Application Support/Sublime Text",
      "~/Library/Caches/com.sublimetext.#{version[0]}",
      "~/Library/Caches/com.sublimetext.3",
      "~/Library/Caches/Sublime Text (Safe Mode)",
      "~/Library/Caches/Sublime Text 3",
      "~/Library/Caches/Sublime Text",
      "~/Library/HTTPStorages/com.sublimetext.#{version[0]}",
      "~/Library/HTTPStorages/com.sublimetext.3",
      "~/Library/Preferences/com.sublimetext.#{version[0]}.plist",
      "~/Library/Preferences/com.sublimetext.3.plist",
      "~/Library/Saved Application State/com.sublimetext.#{version[0]}.savedState",
      "~/Library/Saved Application State/com.sublimetext.3.savedState",
    ]
  end
  on_linux do
    url "https://download.sublimetext.com/sublime_text_build_#{version}_#{arch}.tar.xz"

    binary "sublime_text/sublime_text", target: "subl"
    artifact "sublime_text/sublime_text.desktop",
             target: "~/.local/share/applications/sublime_text.desktop"
    artifact "sublime_text/Icon/256x256/sublime-text.png",
             target: "~/.local/share/icons/hicolor/256x256/apps/sublime-text.png"

    preflight_steps do
      inreplace "sublime_text/sublime_text.desktop", "/opt/sublime_text/sublime_text",
                "{{HOMEBREW_PREFIX}}/bin/subl"
    end

    zap trash: [
      "~/.cache/sublime-text",
      "~/.config/sublime-text",
      "~/.config/sublime-text-3",
    ]
  end

  name "Sublime Text"
  desc "Text editor for code, markup and prose"
  homepage "https://www.sublimetext.com/"

  livecheck do
    url "https://www.sublimetext.com/updates/#{version[0]}/stable_update_check"
    strategy :json do |json|
      json["latest_version"]&.to_s
    end
  end

  auto_updates true
  conflicts_with cask: "sublime-text@dev"
end
