cask "amiberry" do
  version "8.6.1"
  sha256 arm:          "cc6765185fcb31c8ef10bfbbfc19f268b61132480a4e62afab7affcfa2ae2d76",
         intel:        "cc6765185fcb31c8ef10bfbbfc19f268b61132480a4e62afab7affcfa2ae2d76",
         arm64_linux:  "942ab5638dc783d61a2a060cc248cdb835845acfd5bc66e6ef18a59f9f1d11d7",
         x86_64_linux: "b4c2b01647cc62e7f47e077f0a075204cdd68d33ab545cefc2baf4dde041ecd4"

  on_macos do
    url "https://github.com/BlitterStudio/amiberry/releases/download/v#{version}/Amiberry-#{version}-macOS-universal.dmg"

    depends_on macos: :sequoia

    app "Amiberry.app"

    zap :not_required
  end
  on_linux do
    on_arm do
      url "https://github.com/BlitterStudio/amiberry/releases/download/v#{version}/Amiberry-#{version}-aarch64.AppImage"
      app_image "Amiberry-#{version}-aarch64.AppImage", target: "amiberry.AppImage"
    end
    on_intel do
      url "https://github.com/BlitterStudio/amiberry/releases/download/v#{version}/Amiberry-#{version}-x86_64.AppImage"
      app_image "Amiberry-#{version}-x86_64.AppImage", target: "amiberry.AppImage"
    end

    zap trash: [
      "~/.cache/amiberry",
      "~/.config/amiberry",
    ]
  end

  name "Amiberry"
  desc "Amiga emulator"
  homepage "https://amiberry.com/"

  livecheck do
    url "https://github.com/BlitterStudio/amiberry"
    strategy :github_latest
  end
end
