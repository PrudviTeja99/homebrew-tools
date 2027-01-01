cask "cursor" do
  arch arm: "aarch64", intel: "x86_64"
  url_arch = on_arch_conditional arm: "arm64", intel: "x64"

  version "3.37.16"
  sha256 arm64_linux:  "8fb794f46435ec9f98c5ab61f20b0bc3491cb588b8fc8874a81a721b82c4940f",
         x86_64_linux: "9f9639dd0515908ca1a94e1bda0f1871970a253e14f42577ecc0367190ec6a53"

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
