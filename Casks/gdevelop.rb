cask "gdevelop" do
  version "5.6.287"
  sha256 arm:          "1560d94a01caaa44f145ace7eb0c3a32428fa8edc8bc9e41e6394d3a9203b75c",
         intel:        "1560d94a01caaa44f145ace7eb0c3a32428fa8edc8bc9e41e6394d3a9203b75c",
         arm64_linux:  "4fa7251835b9d581af415a27358a1420f71e7258a5d085980dfce27ab58ce2ca",
         x86_64_linux: "a22cbaf1ee27b082724f16f40220ebda816c4e660442edc96c2836d5b66f8d22"

  on_macos do
    url "https://github.com/4ian/GDevelop/releases/download/v#{version}/GDevelop-#{version.major}-#{version}-universal.dmg"

    depends_on macos: :ventura

    app "GDevelop #{version.major}.app"

    zap :not_required
  end
  on_linux do
    on_arm do
      url "https://github.com/4ian/GDevelop/releases/download/v#{version}/GDevelop-5-#{version}-arm64.AppImage"
      app_image "GDevelop-5-#{version}-arm64.AppImage", target: "gdevelop.AppImage"
    end
    on_intel do
      url "https://github.com/4ian/GDevelop/releases/download/v#{version}/GDevelop-5-#{version}.AppImage"
      app_image "GDevelop-5-#{version}.AppImage", target: "gdevelop.AppImage"
    end

    zap trash: [
      "~/.cache/gdevelop",
      "~/.config/gdevelop",
    ]
  end

  name "GDevelop"
  desc "Open-source, cross-platform game engine designed to be used by everyone"
  homepage "https://gdevelop.io/"

  livecheck do
    url "https://github.com/4ian/GDevelop"
    strategy :github_latest
  end
end
