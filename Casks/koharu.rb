cask "koharu" do
  version "0.125.0"
  sha256 arm:          "9b8b5a5071643db082344897bd293bcd3532c3eaf673cb84e46c69d177987348",
         intel:        "9b8b5a5071643db082344897bd293bcd3532c3eaf673cb84e46c69d177987348",
         arm64_linux:  "45a37734ae362e2bca942893e0edb061bd619b092e862a56b4fd27eaf2e45b7c",
         x86_64_linux: "6e1e214d41296e0ab70048de0926a1bba7e6aab955dca8c500790224d88ab8c1"

  on_macos do
    url "https://github.com/koharu-rs/koharu/releases/download/#{version}/Koharu_#{version}_aarch64.dmg"

    livecheck do
      url :url
      regex(/^v?(\d+(?:\.\d+)+)$/i)
    end
    depends_on arch: :arm64
    depends_on macos: :tahoe

    app "Koharu.app"

    uninstall quit: "Koharu"

    zap trash: [
      "~/Library/Application Support/Koharu",
      "~/Library/Caches/Koharu",
      "~/Library/Logs/Koharu",
      "~/Library/WebKit/Koharu",
    ]
  end
  on_linux do
    on_arm do
      url "https://github.com/koharu-rs/koharu/releases/download/#{version}/Koharu_#{version}_aarch64.AppImage"
      app_image "Koharu_0.121.5_aarch64.AppImage", target: "koharu.AppImage"
    end
    on_intel do
      url "https://github.com/koharu-rs/koharu/releases/download/#{version}/Koharu_#{version}_amd64.AppImage"
      app_image "Koharu_0.121.5_amd64.AppImage", target: "koharu.AppImage"
    end

    livecheck do
      url "https://github.com/koharu-rs/koharu"
      strategy :github_latest
    end

    zap trash: [
      "~/.cache/koharu",
      "~/.config/koharu",
    ]
  end

  name "Koharu"
  desc "ML-powered manga translator"
  homepage "https://koharu.rs/"
end
