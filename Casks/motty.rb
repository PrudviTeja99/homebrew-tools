cask "motty" do
  version "0.5.21"
  sha256 arm:          "9217ad285d1a8be7bf13f40ca0d38aeb51b212812cf940265e7c7d076b67fcee",
         intel:        "deae74785fc10660dda7a9a723187688cd31cf27e902cfc01c4a07b0a45dfaa9",
         arm64_linux:  "a2a8789a4b0988faa8ad51999e58f59ed1f287d8d004fecbaff73061e07d2cac",
         x86_64_linux: "ac8082c7746225b942338b04e38c2da79203162deda2d812e90afb8a0acd3451"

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
