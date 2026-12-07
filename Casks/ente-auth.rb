cask "ente-auth" do
  version "4.4.27"
  sha256 arm:          "9c05d588b612d697f50d5b54cce1677cfac3c38a9aa32910279f68cd81f6c718",
         intel:        "9c05d588b612d697f50d5b54cce1677cfac3c38a9aa32910279f68cd81f6c718",
         x86_64_linux: "3e0d8518211944cb837f680153e4db28079399c85bbc6f26a0b4ea3771806b62"

  on_macos do
    url "https://github.com/ente-io/ente/releases/download/auth-v#{version}/ente-auth-v#{version}.dmg"

    depends_on macos: :monterey

    app "Ente Auth.app"

    zap trash: [
      "~/Library/Application Scripts/io.ente.auth.mac",
      "~/Library/Containers/io.ente.auth.mac",
    ]
  end
  on_linux do
    url "https://github.com/ente-io/ente/releases/download/auth-v#{version}/ente-auth-v#{version}-x86_64.AppImage"

    depends_on arch: :x86_64

    app_image "ente-auth-v#{version}-x86_64.AppImage", target: "ente-auth.AppImage"

    zap trash: [
      "~/.config/ente",
      "~/.local/share/ente_auth",
    ]
  end

  name "Ente Auth"
  desc "Desktop client for 2FA authentication"
  homepage "https://ente.com/auth/"

  livecheck do
    url "https://github.com/ente-io/ente"
    regex(/^auth[._-]v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end
end
