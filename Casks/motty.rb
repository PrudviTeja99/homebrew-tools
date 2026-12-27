cask "motty" do
  version "0.5.11"
  sha256 arm:          "8a64c76b243911099761d2988841ac4db4812d84281facd6ad1e5c4b411c2004",
         intel:        "a5fa63f3b3aa12e2cea16ac632e4567a5e7b5939fd06ff301a0e553bbf2ab37b",
         arm64_linux:  "79fbf79ee27dee95ad5c2866b5108e60c62e09c483aa4a9cdb7f3bedae9202b8",
         x86_64_linux: "290a1a3c1bd5520902764e6c7d6b1107f82c927595512bfdd4d182b2e384c8e5"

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
