cask "koharu" do
  version "0.121.4"
  sha256 arm:          "799baa296210d2764901352854aa702a5aab0475909fe235a08e0688457c7c48",
         intel:        "799baa296210d2764901352854aa702a5aab0475909fe235a08e0688457c7c48",
         arm64_linux:  "5d5a75cf168b362e77e1bbb4a8e36009f3a8f1003582deb347726397b695b424",
         x86_64_linux: "39596203aa6f8333b89e9fc5bbaf52f87a22f91d0eb86917cde2a0d19126108d"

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
