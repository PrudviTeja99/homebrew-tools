cask "darkline" do
  version "1.10.11"
  sha256 arm:          "b5539da6280c0848aef2a11ff39153835753e6ee928a2d7a223f2f48d2a602aa",
         intel:        "b5539da6280c0848aef2a11ff39153835753e6ee928a2d7a223f2f48d2a602aa",
         arm64_linux:  "6771a73ecb283b85924e36ebe2b5413df83bfcc7b1897d21666538e110176336",
         x86_64_linux: "c8a7fcca9770c2b3dbac0fe118a7e48b3b2a5970e8e12296c6266e5e9eefbbdd"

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
