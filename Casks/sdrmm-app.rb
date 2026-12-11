cask "sdrmm-app" do
  version "2.5.3"
  sha256 arm:          "91abfc66159c3a9398800b878d8b9d3e18a590acd4832c1411be90dd99f79a0c",
         intel:        "fcd57d877da12a70f80ab130a15a94170c94f9e7c98945596120c27f2ed38f8a",
         arm64_linux:  "db4e7054c0f304125b397fdda01cd3f7d88dfcf266c3c5dea8fef3db63f74ce4",
         x86_64_linux: "11bfa9131db642cdc968599fca87c57e0c462ecfd0d2620ec24c34add0158038"

  on_macos do
    arch arm: "aarch64", intel: "x64"

    url "https://github.com/Newspicel/sdrmm/releases/download/v#{version}/SDRmm_#{version}_#{arch}.dmg"

    depends_on macos: :monterey

    app "SDRmm.app"

    zap :not_required
  end
  on_linux do
    on_arm do
      url "https://github.com/Newspicel/sdrmm/releases/download/v#{version}/sdrmm-app_#{version}_aarch64.AppImage"
      app_image "sdrmm-app_#{version}_aarch64.AppImage", target: "sdrmm-app.AppImage"
    end
    on_intel do
      url "https://github.com/Newspicel/sdrmm/releases/download/v#{version}/sdrmm-app_#{version}_x86_64.AppImage"
      app_image "sdrmm-app_#{version}_x86_64.AppImage", target: "sdrmm-app.AppImage"
    end

    zap trash: [
      "~/.cache/sdrmm-app",
      "~/.config/sdrmm-app",
    ]
  end

  name "SDR--"
  name "sdrmm"
  desc "Modular, client-server software-defined radio"
  homepage "https://github.com/Newspicel/sdrmm"

  livecheck do
    url "https://github.com/Newspicel/sdrmm"
    strategy :github_latest
  end

  auto_updates true
end
