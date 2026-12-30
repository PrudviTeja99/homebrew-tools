cask "cursor" do
  arch arm: "aarch64", intel: "x86_64"
  url_arch = on_arch_conditional arm: "arm64", intel: "x64"

  version "3.37.9"
  sha256 arm64_linux:  "27a670c55b947b76e4815a7d839968ab11a51aab5e6ea0a60540a60a02b41003",
         x86_64_linux: "0ee5e261e5b2b91348b47cf205de50edc9ffc60ecc52e2ce6377e8805090051a"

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
