cask "motty" do
  version "0.5.24"
  sha256 arm:          "0d6c21cb6cfacb3772b649848834af0264ede618b8f20fd2dc032c495f9a928c",
         intel:        "a3f71e5afe304c07421c515407845b8c575854aed4ade3544a270f20492ff9fb",
         arm64_linux:  "1b8c244c3f5eb0aba9ba3669f04d8e1c2ce0ae24671aa9303b3a07ff3ab01882",
         x86_64_linux: "8509524b1eaee33c0762d727d9caef3d9d116fc1d3bb787f46876184d59a5f2e"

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
