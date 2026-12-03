cask "ardia" do
  version "0.2.49"
  sha256 arm:          "a6b2ac66e4da66ecf7473adbed6bb00e01e4388f908e0e119d97c8a428a2badc",
         intel:        "a6b2ac66e4da66ecf7473adbed6bb00e01e4388f908e0e119d97c8a428a2badc",
         x86_64_linux: "e8f3634919d2393fe9c5046ff806770621af3c2ffa8eb33051cb97aa4f77fede"

  on_macos do
    url "https://github.com/ardia-browser/ardia/releases/download/v#{version}/Ardia-#{version}.dmg"

    depends_on arch: :arm64
    depends_on macos: :sonoma

    app "Ardia.app"

    zap :not_required
  end
  on_linux do
    url "https://github.com/ardia-browser/ardia/releases/download/v#{version}/Ardia-#{version}-linux-x64.AppImage"

    depends_on arch: :x86_64

    app_image "Ardia-#{version}-linux-x64.AppImage", target: "ardia.AppImage"

    zap trash: [
      "~/.cache/ardia",
      "~/.config/ardia",
    ]
  end

  name "Ardia"
  desc "Chromium-based web browser with a vertical tab sidebar"
  homepage "https://ardia.dev/"

  livecheck do
    url "https://github.com/ardia-browser/ardia"
    strategy :github_latest
  end

  auto_updates true
end
