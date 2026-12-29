cask "motty" do
  version "0.5.19"
  sha256 arm:          "bb1a968bdbd886ca7eed6a0b73b2998890d9608a763503a7eb8eae51b7941e9e",
         intel:        "72212a77b96d13dcefa3a6df909511167cb6e4ee127ff4fe98256165ac997ccd",
         arm64_linux:  "60d7b7002c5f832a01ff3bb9b4984c7c2d3284f79432b76667b86dc25c2345c6",
         x86_64_linux: "050bdd150c49f9ae3be710a5d99034db0a2de07c0579c07989f2234f3d44391d"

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
