cask "vapor-app" do
  version "3.10.1"
  sha256 arm:          "2c5f41427f064318c7c4724478ee1aa4bbcaca47cba43b40ef5c8e52c6108c8a",
         intel:        "20ae373a883242d99ed46d4c3b69481f23bcf1bd5b304cdc403cd7688ff185ba",
         x86_64_linux: "1d7d10c14a82c9ef5894ead72a2dff85dc90d02844b07f2de0bb182f12e4be10"

  on_macos do
    arch arm: "AppleSilicon", intel: "macOSx86"

    url "https://github.com/NCAR/VAPOR/releases/download/#{version}/VAPOR#{version.major}-#{version}-#{arch}.dmg"

    app "vapor.app"

    zap :not_required
  end
  on_linux do
    url "https://github.com/NCAR/VAPOR/releases/download/#{version}/VAPOR-#{version}-x86_64.AppImage"

    depends_on arch: :x86_64

    app_image "VAPOR-#{version}-x86_64.AppImage", target: "vapor-app.AppImage"

    zap trash: [
      "~/.cache/vapor-app",
      "~/.config/vapor-app",
    ]
  end

  name "VAPOR"
  desc "Visualisation and analysis platform"
  homepage "https://github.com/NCAR/VAPOR"

  livecheck do
    url "https://github.com/NCAR/VAPOR"
    strategy :github_latest
  end

  auto_updates true
end
