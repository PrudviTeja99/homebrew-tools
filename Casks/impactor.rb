cask "impactor" do
  version "2.7.3"
  sha256 arm:          "d87b4051ef12fe3c79a5c21fc117502b7d99d6fef785f9934cd689c60d971557",
         intel:        "d87b4051ef12fe3c79a5c21fc117502b7d99d6fef785f9934cd689c60d971557",
         arm64_linux:  "3a48ff597b657f0de5a900920f7c025f949e7dbb58d515efc47c4cf31a8a269b",
         x86_64_linux: "9c420954a5edb6cbd14ed389adf8665e1f84561e66c3eb0fe9eb6b8fcb6ad90f"

  on_macos do
    url "https://github.com/khcrysalis/Impactor/releases/download/v#{version}/Impactor-macos-universal.dmg"

    app "Impactor.app"

    zap trash: "~/.config/PlumeImpactor"
  end
  on_linux do
    on_arm do
      url "https://github.com/claration/impactor/releases/download/v#{version}/Impactor-linux-aarch64.appimage"
      app_image "Impactor-linux-aarch64.appimage", target: "impactor.AppImage"
    end
    on_intel do
      url "https://github.com/claration/impactor/releases/download/v#{version}/Impactor-linux-x86_64.appimage"
      app_image "Impactor-linux-x86_64.appimage", target: "impactor.AppImage"
    end

    zap trash: [
      "~/.cache/impactor",
      "~/.config/impactor",
    ]
  end

  name "Impactor"
  desc "Sideloading application for iOS/tvOS"
  homepage "https://github.com/khcrysalis/Impactor/"

  livecheck do
    url "https://github.com/khcrysalis/Impactor"
    strategy :github_latest
  end
end
