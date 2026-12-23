cask "cursor" do
  arch arm: "aarch64", intel: "x86_64"
  url_arch = on_arch_conditional arm: "arm64", intel: "x64"

  version "3.35.19"
  sha256 arm64_linux:  "6e7561fc9d274ebfc97fdd5dbc6bb0117e12c47a9c64edb757dd0a5fb42850cf",
         x86_64_linux: "acc5de748047fd1a276c5d3d913e75a8eacc7c381ccefe52ea9e0dc939fda34b"

  url "https://api2.cursor.sh/updates/download/golden/linux-#{url_arch}/cursor/#{version}"
  name "Cursor"
  desc "Write, edit, and chat about your code with AI"
  homepage "https://cursor.com/"

  livecheck do
    url "https://api2.cursor.sh/updates/download/golden/linux-x64/cursor/latest"
    regex(/Cursor[._-]v?(\d+(?:\.\d+)+)[._-]x86_64\.AppImage/i)
    strategy :header_match
  end

  auto_updates true
  depends_on :linux

  app_image "Cursor-#{version}-#{arch}.AppImage", target: "cursor.AppImage"

  zap trash: [
    "~/.cache/cursor",
    "~/.config/Cursor",
    "~/.cursor",
  ]
end
