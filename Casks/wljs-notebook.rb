cask "wljs-notebook" do
  version "3.4.0"
  sha256 arm:          "a15cf3c801e6ec2113eca6fb481ca141b4b4d75b650eb318593d59dced8cdbfa",
         intel:        "73ec10f36727f0e29e56ed74126b4813be22b717b66be736f075942b5587f787",
         arm64_linux:  "c4aeaf72c49ebe6ca1e6911d1256413e86bc9c61b1c8b92cf17e7366a16eb7e6",
         x86_64_linux: "d73460f68a4132ac09ea0df9138e3d07c82f0a28d0ea329eb2d9e09c49ce7f3b"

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
