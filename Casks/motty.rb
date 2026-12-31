cask "motty" do
  version "0.5.23"
  sha256 arm:          "9e1d6815244749b3d98797278f01ce164ac1dc3070a9a1089af99413fee22c36",
         intel:        "37d0c91725877adb363dc34107cc93c0e6e94ab6f2dd276bf0ead84109c276be",
         arm64_linux:  "c33099350f99d8444414799a474e97e0932b55de6e0089a8edf9cef345083733",
         x86_64_linux: "5dcf577e00705bafd27f8d74ba2d9c987aeadbd9b882635a7e707ec144c34d53"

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
