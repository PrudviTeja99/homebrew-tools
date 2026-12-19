cask "koharu" do
  version "0.126.0"
  sha256 arm:          "4aef37687493e7efc8ec853e25f196a92c44999be519d4ad04d9d627983c365f",
         intel:        "4aef37687493e7efc8ec853e25f196a92c44999be519d4ad04d9d627983c365f",
         arm64_linux:  "98e438f74ced8034b8c3a432077af9a360e0dfeafa28a21a35addf8796ad9e38",
         x86_64_linux: "7e8cb93c2cbaa865e0e78b1c66ada7736fb9f341fb35fffc454c886d7be603f1"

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
