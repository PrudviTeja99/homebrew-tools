cask "motty" do
  version "0.5.15"
  sha256 arm:          "8d32307d8df2ec077edcb7536f1e20c7c4d73f29e606e300e735067b1fb14a83",
         intel:        "e9c5243be1ceb1db12c91681bef6cf8d2b5bee5db4a030f0a1d1998e1cc41bec",
         arm64_linux:  "65e0b8fe9b7103aafa85fe0767f4dba7834f21663372be0b5f0f560477fee62c",
         x86_64_linux: "951c67bfef7856f4ee86cb22ae82a84ba4be3b8dfaaaa645cc77645b6b2409ab"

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
