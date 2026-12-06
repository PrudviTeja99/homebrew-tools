cask "gyroflow" do
  version "1.7.1"
  sha256 arm:          "2e2f3337c6fdda5db34d0f548c77542930fed8b0e1691723684078b62c46b406",
         intel:        "2e2f3337c6fdda5db34d0f548c77542930fed8b0e1691723684078b62c46b406",
         x86_64_linux: "492c0bd256a5156ceff4a075393aa393ce42ea3b273a0fa9805b41957410e492"

  on_macos do
    url "https://github.com/gyroflow/gyroflow/releases/download/v#{version}/Gyroflow-mac-universal.dmg"

    app "Gyroflow.app"

    zap trash: [
      "~/Library/Application Support/Gyroflow",
      "~/Library/Caches/Gyroflow",
    ]
  end
  on_linux do
    url "https://github.com/gyroflow/gyroflow/releases/download/v#{version}/Gyroflow-linux64.AppImage"

    depends_on arch: :x86_64

    app_image "Gyroflow-linux64.AppImage", target: "gyroflow.AppImage"

    zap trash: [
      "~/.cache/gyroflow",
      "~/.config/gyroflow",
    ]
  end

  name "Gyroflow"
  desc "Video stabilization using gyroscope data"
  homepage "https://gyroflow.xyz/"

  livecheck do
    url "https://github.com/gyroflow/gyroflow"
    strategy :github_latest
  end
end
