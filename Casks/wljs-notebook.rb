cask "wljs-notebook" do
  version "3.4.1"
  sha256 arm:          "00d0acaf1bc99af751d0234579df513386caf8ce254cc029d3cab51fa5039d95",
         intel:        "98180669af81528ffac9dbf0164bf2dee269188c7b856a2a86df4a5ef985b1f3",
         arm64_linux:  "6503346b7d1d583849ea7f5afd22bd5a2154157f88db39ea3fb241278e2e93e1",
         x86_64_linux: "729b0099d6fcb69119b68037663f901dd1f39d0d482f73439a493ffe59509740"

  on_macos do
    arch arm: "arm64", intel: "x64"

    url "https://github.com/JerryI/wolfram-js-frontend/releases/download/v#{version}/wljs-notebook-#{version}-#{arch}-macos.dmg"

    depends_on macos: :monterey

    app "WLJS Notebook.app"

    zap :not_required
  end
  on_linux do
    on_arm do
      url "https://github.com/WLJSTeam/wljs-notebook/releases/download/v#{version}/wljs-notebook-#{version}-arm64-gnulinux.AppImage"
      app_image "wljs-notebook-#{version}-arm64-gnulinux.AppImage", target: "wljs-notebook.AppImage"
    end
    on_intel do
      url "https://github.com/WLJSTeam/wljs-notebook/releases/download/v#{version}/wljs-notebook-#{version}-x86_64-gnulinux.AppImage"
      app_image "wljs-notebook-#{version}-x86_64-gnulinux.AppImage", target: "wljs-notebook.AppImage"
    end

    zap trash: [
      "~/.cache/wljs-notebook",
      "~/.config/wljs-notebook",
    ]
  end

  name "WLJS Notebook"
  desc "Javascript frontend for Wolfram Engine"
  homepage "https://jerryi.github.io/wljs-docs/"

  livecheck do
    url "https://github.com/JerryI/wolfram-js-frontend"
    strategy :github_latest
  end

  auto_updates true
end
