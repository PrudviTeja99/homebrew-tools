cask "motty" do
  version "0.5.20"
  sha256 arm:          "076e734318a5ade406a981b9d8a432e89d73aee0a295a6ad03e5231e6791cba1",
         intel:        "93f63b0a93db8a1cb0efe327d73dff0ab8959ec5b2a96398e9d8051511875a36",
         arm64_linux:  "a779760bc2d3abfb3455e21011e6a9dd7158ad8621701ae76a62949b58ab760f",
         x86_64_linux: "90bc961c17ee112f74fe9628b02b7239499f47527e163e994393bcc95cf0f2a8"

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
