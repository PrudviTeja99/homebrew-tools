cask "r2modman" do
  version "3.2.22"
  sha256 x86_64_linux: "3bb6423be6aa19c0df4691bde27b331ebe9d68d36d14fb56110c5f3c842d58b6"

  url "https://github.com/ebkr/r2modmanPlus/releases/download/v#{version}/r2modman-#{version}.AppImage"
  name "r2modman"
  desc "Simple and easy-to-use mod manager for many games using Thunderstore"
  homepage "https://github.com/ebkr/r2modmanPlus"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :x86_64
  depends_on :linux

  app_image "r2modman-#{version}.AppImage", target: "r2modman.AppImage"

  zap trash: [
    "~/.config/r2modman",
    "~/.config/r2modmanPlus-local",
  ]
end
