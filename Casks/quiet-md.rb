cask "quiet-md" do
  on_macos do
    version "0.2.21"
    sha256 "44de929bd5a3085b7e762e4e9ecc3b7f94d1cfc64d52cb0d9843d351ba0baa15"

    url "https://github.com/s1dashu/quiet-md/releases/download/v#{version}/quiet-md-#{version}-macos-arm64.dmg"

    livecheck do
      url "https://github.com/s1dashu/quiet-md"
      strategy :github_latest
    end

    depends_on arch: :arm64
    depends_on macos: :ventura

    app "Quiet.app"
    binary "#{appdir}/Quiet.app/Contents/MacOS/quiet"

    zap trash: [
      "~/Library/Application Support/quiet-md",
      "~/Library/Application Support/quiet.md",
      "~/Library/Caches/com.s1dashu.quietmd",
      "~/Library/Caches/quiet-md",
      "~/Library/Logs/quiet.md",
      "~/Library/Preferences/com.s1dashu.quietmd.plist",
    ]
  end
  on_linux do
    version "0.2.21"
    sha256 "d89ba7fd8fce538f2278ee78c133b089d184d1ec392ca668d36118a504737e7b"

    url "https://github.com/s1dashu/quiet-md/releases/download/v#{version}/quiet-md-#{version}-x86_64.AppImage"

    livecheck do
      url "https://github.com/s1dashu/quiet-md"
      strategy :github_latest
    end

    depends_on arch: :x86_64

    app_image "quiet-md-#{version}-x86_64.AppImage", target: "quiet-md.AppImage"

    zap trash: [
      "~/.cache/quiet-md",
      "~/.config/quiet-md",
    ]
  end

  name "Quiet"
  desc "Markdown editor"
  homepage "https://quiet.md/"

  auto_updates true
  conflicts_with cask: "quiet"
end
