cask "pia" do
  version "4.2.0"
  sha256 arm:          "69dbd1a5e217697f645f3475e9fac3d45e9c037f6223314fa9d6a2e158a9f177",
         intel:        "69dbd1a5e217697f645f3475e9fac3d45e9c037f6223314fa9d6a2e158a9f177",
         arm64_linux:  "17eb53bff2d1b0dfae9d74d42d82a788a5802f4adf561d09da32c35640d41eb9",
         x86_64_linux: "6643be3edbcd8d6bc0b5f4c43d5f869f9f73fa362e93169fdbf0c8f5a194889a"

  on_macos do
    url "https://github.com/LINCnil/pia/releases/download/v#{version}/pia-#{version}-universal.dmg"

    depends_on macos: :ventura

    app "pia.app"

    zap :not_required
  end
  on_linux do
    on_arm do
      url "https://github.com/LINCnil/pia/releases/download/v#{version}/pia-#{version}-arm64.AppImage"
      app_image "pia-#{version}-arm64.AppImage", target: "pia.AppImage"
    end
    on_intel do
      url "https://github.com/LINCnil/pia/releases/download/v#{version}/pia-#{version}.AppImage"
      app_image "pia-#{version}.AppImage", target: "pia.AppImage"
    end

    zap trash: [
      "~/.cache/pia",
      "~/.config/pia",
    ]
  end

  name "Pia"
  desc "Privacy Impact Assessment Tool"
  homepage "https://github.com/LINCnil/pia"

  livecheck do
    url "https://github.com/LINCnil/pia"
    strategy :github_latest
  end
end
