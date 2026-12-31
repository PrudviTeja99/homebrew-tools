cask "quiet-md" do
  on_macos do
    version "0.2.19"
    sha256 "06f34c70a3ea8ec8b7e583c785357c5b469561de3735159fede821c59b3bf806"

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
    version "0.2.17"
    sha256 "c0ffd37ebc1bd1ec5e0335636331f7cf2fb0587af3f9f7d9a1d336c22f998d2e"

    url "https://github.com/s1dashu/quiet-md/releases/download/v#{version}/quiet-md-#{version}-x86_64.AppImage"

    livecheck do
      skip "Linux builds discontinued after 0.2.17"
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
