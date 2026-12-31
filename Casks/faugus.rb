cask "faugus" do
  version "2.7.4-1"
  sha256 x86_64_linux: "87b56e3f8d277fc0be77ad0c3d6f49847e1504186766966f23d76df7651d5e8a"

  url "https://github.com/Faugus/faugus-launcher/releases/download/#{version.major_minor_patch}/Faugus-#{version}-x86_64.AppImage"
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
