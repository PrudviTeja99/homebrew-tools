cask "motty" do
  version "0.5.10"
  sha256 arm:          "4f63d41d46bb3817e45fdbb43fe197e809f09d162069351a6304fd91b078e953",
         intel:        "49a4dd9478400ba69f7e2a0784b0dfa1bf584571fb6d9d9bbce736157607b4f9",
         arm64_linux:  "442fba6fccb4596cb8e442417d37ce92890c56c97bcc4457afc3202c7e1d5cf9",
         x86_64_linux: "a8e414efdb79ae210f63a76deb50c0ba79d9538d09b23d0818a10ec93cf702ce"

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
