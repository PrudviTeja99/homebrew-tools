cask "darkline" do
  version "1.9.11"
  sha256 arm:          "e8976ff10053b885d2a6bd3526e32b29f23df927aaca0401dc8ab8e0184478ac",
         intel:        "e8976ff10053b885d2a6bd3526e32b29f23df927aaca0401dc8ab8e0184478ac",
         arm64_linux:  "917d532a5af8bd58c85166d889ddec3fa183d915e2551a7c3ef16e4cdf539c42",
         x86_64_linux: "dd4ac499a8c9109aed088ee24f0ee0227fc043c28ec106773f76bd2e2ccb2ecf"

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
