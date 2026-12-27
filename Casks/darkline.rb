cask "darkline" do
  version "1.7.6"
  sha256 arm:          "f9b5137aa129afa23c243d26ad7ec79d59b02a631c6394ba8d26649c83d24e94",
         intel:        "f9b5137aa129afa23c243d26ad7ec79d59b02a631c6394ba8d26649c83d24e94",
         arm64_linux:  "adc4ff85ab114455cb19862d53543538ed49fc8a7d2d51e640736bdb280d6b7a",
         x86_64_linux: "846ec2bfed5db61a16c2ffe28d3ddb5520ff8710b5c9cb488a754fd4910c0b87"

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
