cask "gale" do
  version "1.24.0"
  sha256 x86_64_linux: "eab2467a8818c5738bc25ca82d3cf4e919ec8063c0f1c033994850618e9fab54"

  url "https://github.com/Kesomannen/gale/releases/download/#{version}/Gale_#{version}_amd64.AppImage"
  name "Gale"
  desc "Lightweight Thunderstore mod manager"
  homepage "https://github.com/Kesomannen/gale"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :x86_64
  depends_on :linux

  app_image "Gale_#{version}_amd64.AppImage", target: "gale.AppImage"

  zap trash: [
    "~/.config/com.kesomannen.gale",
    "~/.local/share/com.kesomannen.gale",
  ]
end
