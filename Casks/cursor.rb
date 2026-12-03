cask "cursor" do
  version "3.32.25"
  sha256 arm:          "62e6d91122eb915817daabfe20f29d6a9beec4a2c7bb3ace66e915fe2da53d6a",
         intel:        "6898c4819087514df8101bae05162bfbb63b618ac95887d9ceb0d55670e0681c",
         arm64_linux:  "55136a333978dc01fe6d3031b83b93538f7c3994e0912e3429728b87eb969490",
         x86_64_linux: "110d123ca92cca7b9969b884acde970d4798355774aff75dcf576d9743374ab0"

  on_macos do
    arch arm: "arm64", intel: "x64"

    url "https://api2.cursor.sh/updates/download/golden/darwin-#{arch}/cursor/#{version}"

    depends_on macos: :monterey

    app "Grok Build.app", target: "Cursor.app"
    binary "#{appdir}/Cursor.app/Contents/Resources/app/bin/code", target: "cursor"

    zap trash: [
      "~/.cursor",
      "~/.cursor-tutor",
      "~/Library/Application Support/Caches/cursor-updater",
      "~/Library/Application Support/Cursor",
      "~/Library/Caches/com.todesktop.*",
      "~/Library/Caches/com.todesktop.*.ShipIt",
      "~/Library/HTTPStorages/com.todesktop.*",
      "~/Library/Logs/Cursor",
      "~/Library/Preferences/ByHost/com.todesktop.*.ShipIt.*.plist",
      "~/Library/Preferences/com.todesktop.*.plist",
      "~/Library/Saved Application State/com.todesktop.*.savedState",
      "~/Library/Saved Application State/todesktop.com.ToDesktop-Installer.savedState",
    ]
  end
  on_linux do
    on_arm do
      url "https://api2.cursor.sh/updates/download/golden/linux-arm64/cursor/#{version}"
      app_image "Cursor-#{version}-aarch64.AppImage", target: "cursor.AppImage"
    end
    on_intel do
      url "https://api2.cursor.sh/updates/download/golden/linux-x64/cursor/#{version}"
      app_image "Cursor-#{version}-x86_64.AppImage", target: "cursor.AppImage"
    end

    zap trash: [
      "~/.cache/cursor",
      "~/.config/Cursor",
      "~/.cursor",
    ]
  end

  name "Cursor"
  desc "Write, edit, and chat about your code with AI"
  homepage "https://cursor.com/"

  livecheck do
    url "https://api2.cursor.sh/updates/download/golden/linux-x64/cursor/latest"
    regex(/Cursor[._-]v?(\d+(?:\.\d+)+)[._-]x86_64\.AppImage/i)
    strategy :header_match
  end

  auto_updates true
end
