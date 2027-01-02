cask "motty" do
  version "0.5.25"
  sha256 arm:          "e4a29dd05175f33a0c0a73e1833e1cb0436cca66eeb02b27d16c99b097472271",
         intel:        "25bb2ef13453f727257114e4cf978e672ab4e93ecf023336f16668dcb86f1613",
         arm64_linux:  "2f0b7278fedd490e7c5755d01de07f0520e35ba1b2ffe91cdb000e048c47cee4",
         x86_64_linux: "f4778d3be6bca1df3a2af033f487b276cefa41d986b702d517addfc8882611a5"

  on_macos do
    arch arm: "arm64", intel: "amd64"

    url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"

    depends_on macos: :monterey

    app "Motty.app"

    zap trash: "~/Library/Application Support/motty"
  end
  on_linux do
    on_arm do
      url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-linux-arm64.AppImage"
      app_image "motty-#{version}-linux-arm64.AppImage", target: "motty.AppImage"
    end
    on_intel do
      url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-linux-amd64.AppImage"
      app_image "motty-#{version}-linux-amd64.AppImage", target: "motty.AppImage"
    end

    livecheck do
      url "https://github.com/t8y2/motty"
      strategy :github_latest
    end

    zap trash: [
      "~/.cache/motty",
      "~/.config/motty",
    ]
  end

  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
end
