cask "faugus-launcher" do
    arch intel: "x86_64"

    version "2.6.1-1"
    sha256 x86_64_linux: "fafcb498f1d5559a82a0352f97e726f8d8ed1b1f396e2bb4f5788e881c9b788a"

    url "https://github.com/Faugus/faugus-launcher/releases/download/2.6.1/Faugus-#{version}-#{arch}.AppImage"
    name "Faugus"
    desc "A simple and lightweight app for running Windows games using UMU-Launcher"
    homepage "https://github.com/Faugus/faugus-launcher"

    livecheck do
      url :url
      strategy :github_latest
    end

    app_image "Faugus-#{version}-#{arch}.AppImage", target: "Faugus.AppImage"

    zap trash: [
      "~/.config/faugus-launcher",
      "~/.local/share/faugus-launcher",
      "~/.local/state/faugus-launcher"
    ]
end
