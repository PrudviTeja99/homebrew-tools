cask "cursor" do
  arch arm: "aarch64", intel: "x86_64"
  url_arch = on_arch_conditional arm: "arm64", intel: "x64"

  version "3.33.23"
  sha256 arm64_linux:  "c20302f855157c8af5080726ed76898eacbfb1f2d0544c884b5db216b90bd42d",
         x86_64_linux: "394c45a612378a11675b9cd9434c3191631b17342135c20f39a10c8e64ae043c"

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
