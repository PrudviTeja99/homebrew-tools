cask "r2modman" do
  version "3.2.23"
  sha256 x86_64_linux: "4eeefb2a5916303e3730088d45285cf3873b7ed65f8819f174ff1cb60ca2af44"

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
