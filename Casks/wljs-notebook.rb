cask "wljs-notebook" do
  version "3.2.2"
  sha256 arm:          "e3185ebef3b0f74ce1d7d3d918a91bbd7b6b657d729507a94d7f09286eb30760",
         intel:        "1859e0c42b3174818974e27ff176226bed940fd3e1b3d579bda29ba404a13158",
         arm64_linux:  "7d1a64c16ada1d78b5c023a49fbc2796fd8349191d8837b0006aab3738380905",
         x86_64_linux: "48987382f713a378bda3d4435034ffccf469da6cb2990f7d5b95149de1e871d4"

  on_macos do
    arch arm: "arm64", intel: "x64"

    url "https://github.com/JerryI/wolfram-js-frontend/releases/download/v#{release_version}/wljs-notebook-#{version.csv.first}-#{arch}-macos.dmg"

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
