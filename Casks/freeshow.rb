cask "freeshow" do
  version "1.6.7"
  sha256 arm:          "4bee5ba1a9b63d082159672b53dce82b1baf9b442ce4942e5da0b3f32a0a8ddf",
         intel:        "4378f418aa047900e9cf0ccca880ee7770408fe6893870b04ce09e4d1e9fa93f",
         arm64_linux:  "fec44b4701c05c103be55eb0452396a5b2115163c23a487a42d78d473d0f457d",
         x86_64_linux: "bc6a20b6ff0975d4753215f30a4a3f305cd27473bdb0e6f02a56a631064c35ef"

  on_macos do
    arch arm: "arm64", intel: "x64"

    url "https://github.com/ChurchApps/FreeShow/releases/download/v#{version}/FreeShow-#{version}-#{arch}.zip"

    depends_on macos: :ventura

    app "FreeShow.app"

    zap :not_required
  end
  on_linux do
    on_arm do
      url "https://github.com/ChurchApps/FreeShow/releases/download/v#{version}/FreeShow-#{version}-arm64.AppImage"
      app_image "FreeShow-#{version}-arm64.AppImage", target: "freeshow.AppImage"
    end
    on_intel do
      url "https://github.com/ChurchApps/FreeShow/releases/download/v#{version}/FreeShow-#{version}-x86_64.AppImage"
      app_image "FreeShow-#{version}-x86_64.AppImage", target: "freeshow.AppImage"
    end

    zap trash: [
      "~/.cache/freeshow",
      "~/.config/freeshow",
    ]
  end

  name "FreeShow"
  desc "Presentation software"
  homepage "https://freeshow.app/"

  livecheck do
    url "https://github.com/ChurchApps/FreeShow"
    strategy :github_latest
  end

  auto_updates true
end
