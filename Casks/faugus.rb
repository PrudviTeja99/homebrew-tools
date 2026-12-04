cask "faugus" do
  version "2.6.1-1"
  sha256 x86_64_linux: "fafcb498f1d5559a82a0352f97e726f8d8ed1b1f396e2bb4f5788e881c9b788a"

  url "https://github.com/Faugus/faugus-launcher/releases/download/2.6.1/Faugus-#{version}-x86_64.AppImage"
  name "Faugus"
  desc "Simple and lightweight app for running Windows games using UMU-Launcher"
  homepage "https://github.com/Faugus/faugus-launcher"

  livecheck do
    url :url
    regex(/^Faugus[._-]v?(\d+(?:\.\d+)+(?:-\d+)?)-x86_64\.AppImage$/i)
    strategy :github_latest do |json, regex|
      json["assets"]&.map do |asset|
        match = asset["name"]&.match(regex)
        next if match.blank?

        match[1]
      end
    end
  end

  depends_on arch: :x86_64
  depends_on :linux

  app_image "Faugus-#{version}-x86_64.AppImage", target: "Faugus.AppImage"

  zap trash: [
    "~/.config/faugus-launcher",
    "~/.local/share/faugus-launcher",
    "~/.local/state/faugus-launcher",
  ]
end
