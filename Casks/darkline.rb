cask "darkline" do
  version "1.9.7"
  sha256 arm:          "fc92a66d1448b8256333bccab8ed6698e256e5837264f25dc58c74a9a5aa7405",
         intel:        "fc92a66d1448b8256333bccab8ed6698e256e5837264f25dc58c74a9a5aa7405",
         arm64_linux:  "4f343ba264577a30560865af03987d4ee78fac0e0fad991de890f3ae5333a9d3",
         x86_64_linux: "20a785301da765910a7c6fcef2b2c55a78f0a8888fda4097496d61ef1348e325"

  on_macos do
    url "https://github.com/anomalyco/darkline/releases/download/v#{version}/Darkline-#{version}-macos-universal.dmg"

    livecheck do
      url "https://anoma.ly/release/darkline/desktop/stable.json"
      strategy :json do |json|
        json.dig("release", "version")
      end
    end
    depends_on macos: :ventura

    app "Darkline.app"

    uninstall quit: "anomaly.darkline"

    zap trash: [
      "#{appdir}/.Darkline-update-*",
      "~/Library/Application Support/anomaly.darkline",
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/anomaly.darkline.sfl*",
      "~/Library/Caches/anomaly.darkline",
      "~/Library/Logs/anomaly.darkline",
    ]
  end
  on_linux do
    on_arm do
      url "https://github.com/anomalyco/darkline/releases/download/v#{version}/darkline-#{version}-linux-arm64.AppImage"
      app_image "darkline-1.7.2-linux-arm64.AppImage", target: "darkline.AppImage"
    end
    on_intel do
      url "https://github.com/anomalyco/darkline/releases/download/v#{version}/darkline-#{version}-linux-x64.AppImage"
      app_image "darkline-1.7.2-linux-x64.AppImage", target: "darkline.AppImage"
    end

    livecheck do
      url "https://github.com/anomalyco/darkline"
      strategy :github_latest
    end

    zap trash: [
      "~/.cache/darkline",
      "~/.config/darkline",
    ]
  end

  name "Darkline"
  desc "PDF reader and editor"
  homepage "https://anoma.ly/darkline/"

  auto_updates true
end
