cask "minizincide" do
  version "2.11.1"
  sha256 arm:          "ad0c3344fd02ee20f3ecb840b94f7af128376186e63c79abd0d0091fdd5ff44e",
         intel:        "a02cbae8e448c2f2e0e0b0c3c1c49a3e75e02a6eabd8a316caf9dcc483952c2e",
         x86_64_linux: "13b94e7d474acce063cc829c4bd924b200c0cb236aa2126aeab33a3ea21ab3f8"

  on_macos do
    arch arm: "aarch64", intel: "x86_64"

    url "https://github.com/MiniZinc/MiniZincIDE/releases/download/#{version}/MiniZincIDE-#{version}-#{arch}-apple-darwin.dmg"

    depends_on macos: :ventura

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
