cask "acreom" do
  version "1.20.4"
  sha256 arm:          "91b673c58c1c531f3dd7c16d7a2c2f4a4bc7e5cde04e04fa54f54e50214e1233",
         intel:        "b6236f94fad998b9fba7ac476967b8d29fd038fc44fb293e16b250cfc946c3e3",
         x86_64_linux: "fafcb498f1d5559a82a0352f97e726f8d8ed1b1f396e2bb4f5788e881c9b788a"

  on_macos do
    arch arm: "-arm64"

    url "https://github.com/Acreom/app/releases/download/v#{version}/acreom-#{version}#{arch}.dmg"

    app "acreom.app"

    zap :not_required
  end
  on_linux do
    url "https://github.com/Acreom/app/releases/download/v#{version}/acreom-#{version}.AppImage"

    depends_on arch: :x86_64

    app_image "acreom-#{version}.AppImage", target: "acreom.AppImage"

    zap trash: [
      "~/.cache/acreom",
      "~/.config/acreom",
    ]
  end

  name "acreom"
  desc "Personal knowledge base for developers"
  homepage "https://acreom.com/"

  livecheck do
    url "https://github.com/Acreom/app"
    strategy :github_latest
  end
end
