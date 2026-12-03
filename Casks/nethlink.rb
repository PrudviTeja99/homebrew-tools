cask "nethlink" do
  version "1.6.1"
  sha256 arm:          "a43af31e00b4b5e4c3fcde2c954650532b7aac424374fa9a0952508686495034",
         intel:        "f4c7778e528bcc9617edd23a786c29786d1dba0059b46cbb1bc23a834faff6a3",
         x86_64_linux: "4fcae9795dc3f0cef601d67879b1d14622f876628c96443d1802c1c72abb5426"

  on_macos do
    arch arm: "arm64", intel: "x64"

    url "https://github.com/NethServer/nethlink/releases/download/v#{version}/nethlink-#{version}-#{arch}.dmg"

    app "NethLink.app"

    zap :not_required
  end
  on_linux do
    url "https://github.com/NethServer/nethlink/releases/download/v#{version}/nethlink-#{version}.AppImage"

    depends_on arch: :x86_64

    app_image "nethlink-1.7.0.AppImage", target: "nethlink.AppImage"

    zap trash: [
      "~/.cache/nethlink",
      "~/.config/nethlink",
    ]
  end

  name "NethLink"
  desc "Link NethServer systems and provide remote access tools"
  homepage "https://github.com/NethServer/nethlink"

  livecheck do
    url "https://github.com/NethServer/nethlink"
    strategy :github_latest
  end

  auto_updates true
end
