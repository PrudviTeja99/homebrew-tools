cask "openaudible" do
  version "5.4"
  sha256 arm:          "86a448900d664e36376bf2dd64cc36b13d5cbd3c49240d00cbab8fcfd705e5a5",
         intel:        "86a448900d664e36376bf2dd64cc36b13d5cbd3c49240d00cbab8fcfd705e5a5",
         x86_64_linux: "93b522714749d38cb437436410f89b386280833e33029ee06455696088f59035"

  on_macos do
    url "https://github.com/openaudible/openaudible/releases/download/v#{version}/OpenAudible_#{version}.dmg"

    app "OpenAudible.app"

    zap trash: "~/Library/Preferences/org.openaudible.openaudible.plist",
        rmdir: "~/Library/OpenAudible"
  end
  on_linux do
    url "https://github.com/openaudible/openaudible/releases/download/v#{version}/OpenAudible_#{version}_x86_64.AppImage"

    depends_on arch: :x86_64

    app_image "OpenAudible_#{version}_x86_64.AppImage", target: "openaudible.AppImage"

    zap trash: [
      "~/.cache/openaudible",
      "~/.config/openaudible",
    ]
  end

  name "OpenAudible"
  desc "Audiobook manager for Audible users"
  homepage "https://openaudible.org/"

  livecheck do
    url "https://github.com/openaudible/openaudible"
    strategy :github_latest
  end
end
