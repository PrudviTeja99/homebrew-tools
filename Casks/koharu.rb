cask "koharu" do
  version "0.127.2"
  sha256 arm:          "a356d95bdd6f4b98f8d32065e4a87dc224d374054449838b499d9e2e101f1e99",
         intel:        "a356d95bdd6f4b98f8d32065e4a87dc224d374054449838b499d9e2e101f1e99",
         arm64_linux:  "9866a16813dea674fa7e1cc992feb3707eb5f2893f9331b27b5462d944360f70",
         x86_64_linux: "f91ab5f20a12743c833da38b672431decde37ad986a089ef40282acbbb9bb10e"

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
