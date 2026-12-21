cask "koharu" do
  version "0.127.3"
  sha256 arm:          "39f4749810b812a85d5f7f0e25b2577c620a3981a8cd560090077b538b3fc2b6",
         intel:        "39f4749810b812a85d5f7f0e25b2577c620a3981a8cd560090077b538b3fc2b6",
         arm64_linux:  "da3c664012f9262172ce8c9c4f01b7cdb8c699be524a0c69df29fe5fe4e9ad52",
         x86_64_linux: "aee4440f9d4f8a69c3329f3c70727a4eaf3dcdf92d14feb8ec1c22048c919a3b"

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
