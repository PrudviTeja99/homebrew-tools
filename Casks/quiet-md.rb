cask "quiet-md" do
  version "0.2.17"
  sha256 arm:          "896bfc6d0ca3c19d1ff747230ea91d08e8a80ac628f3ce57f3bbd9ddc8a548d8",
         intel:        "76799b4d3302e494d6cf7b105d8c1fd0be049279577b8010557dbf471fb617b0",
         x86_64_linux: "c0ffd37ebc1bd1ec5e0335636331f7cf2fb0587af3f9f7d9a1d336c22f998d2e"

  on_macos do
    arch arm: "arm64", intel: "x86_64"

    url "https://github.com/s1dashu/quiet-md/releases/download/v#{version}/quiet-md-#{version}-macos-#{arch}.dmg"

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
