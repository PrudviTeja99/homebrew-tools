cask "sdrmm-app" do
  version "2.5.5"
  sha256 arm:          "5f8a08a6386e7b655444aedd4d32f5e6924335d6cabbac42e6e3e9b52e4ff2dc",
         intel:        "4d74f594928e1c5690be5cde307110a7523fd3098ab28ed0f0146638edfadd19",
         arm64_linux:  "b950029e5dbeae7cd2a2a249e12a6510348289ac789aedb33c09a6ea9a30d17e",
         x86_64_linux: "fd5a518422ed676f7b4a81a57c98b9d1013e1ac4fa2efba80a00e1c3d783ac35"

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
