cask "picgo" do
  version "3.0.4"
  sha256 arm:          "11c06eb99255279238f794a89c63ef9d57f7051c1ffdb31f2b7e6b903902da74",
         intel:        "30893c9a1d76de348baf149ca2fe15136e33f18a4d304e6129218c3ac4206f46",
         arm64_linux:  "8c70a7d9b52af27f3ccbc70828bd592410252e112c501462873d6f7589bf5daa",
         x86_64_linux: "57cd8f183c596dee01e6489d089771ef93b521b0c84cc038c13c9348a4dd8b9b"

  on_macos do
    arch arm: "arm64", intel: "x64"

    url "https://github.com/Molunerfinn/PicGo/releases/download/v#{version}/PicGo-#{version}-#{arch}.dmg"

    depends_on macos: :monterey

    app "PicGo.app"

    zap :not_required
  end
  on_linux do
    on_arm do
      url "https://github.com/Molunerfinn/PicGo/releases/download/v#{version}/PicGo-#{version}-arm64.AppImage"
      app_image "PicGo-#{version}-arm64.AppImage", target: "picgo.AppImage"
    end
    on_intel do
      url "https://github.com/Molunerfinn/PicGo/releases/download/v#{version}/PicGo-#{version}-x86_64.AppImage"
      app_image "PicGo-#{version}-x86_64.AppImage", target: "picgo.AppImage"
    end

    zap trash: [
      "~/.cache/picgo",
      "~/.config/picgo",
    ]
  end

  name "PicGo"
  desc "Tool for uploading images"
  homepage "https://picgo.app/"

  livecheck do
    url "https://github.com/Molunerfinn/PicGo"
    strategy :github_latest
  end
end
