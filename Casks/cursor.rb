cask "cursor" do
  arch arm: "aarch64", intel: "x86_64"
  url_arch = on_arch_conditional arm: "arm64", intel: "x64"

  version "3.33.34"
  sha256 arm64_linux:  "e4d07366aa2883879bfde9f6792bddcc657f5a1e7a218fe58e79fbd14950a16b",
         x86_64_linux: "e46624a2cb909b50d909ffb4b0da720ec618204875b30aed77a010b49a1fc13d"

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
