cask "darkline" do
  version "1.10.7"
  sha256 arm:          "f860ad101ca87ae685ac1f1adf83081ae7d9815475858b4093cb11ef841a2816",
         intel:        "f860ad101ca87ae685ac1f1adf83081ae7d9815475858b4093cb11ef841a2816",
         arm64_linux:  "d3c5bfa469d20497cba525cc7e4d5715c11a9134b5993d6a46ff547ce3d0b7ab",
         x86_64_linux: "7d404ce1c70fa7a09320d979dafc4c6eb1af2d499d5747b582be51d23fb0e32c"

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
