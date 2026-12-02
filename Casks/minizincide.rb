cask "minizincide" do
  version "2.11.0"
  sha256 arm:          "4ac0f50a5b504bebc34eb82ee34daeb094a25e012ba5d424b8c3641b4e37c2e1",
         intel:        "cbe5533046a97173cd698f9913aee0ec4cf84e2746924f627cbada798ed3aa93",
         x86_64_linux: "b982c0becf0939a9c91f3333e9833bc6d84423dfc26913eb9d1e34625c849974"

  on_macos do
    arch arm: "aarch64", intel: "x86_64"

    url "https://github.com/MiniZinc/MiniZincIDE/releases/download/#{version}/MiniZincIDE-#{version}-#{arch}-apple-darwin.dmg"

    depends_on macos: :monterey

    app "MiniZincIDE.app"

    zap :not_required
  end
  on_linux do
    url "https://github.com/MiniZinc/MiniZincIDE/releases/download/#{version}/MiniZincIDE-#{version}-x86_64-linux-gnu.AppImage"

    depends_on arch: :x86_64

    app_image "MiniZincIDE-#{version}-x86_64-linux-gnu.AppImage", target: "minizincide.AppImage"

    zap trash: [
      "~/.cache/minizincide",
      "~/.config/minizincide",
    ]
  end

  name "MiniZincIDE"
  desc "Open-source constraint modelling language and IDE"
  homepage "https://www.minizinc.org/index.html"

  livecheck do
    url "https://github.com/MiniZinc/MiniZincIDE"
    strategy :github_latest
  end
end
