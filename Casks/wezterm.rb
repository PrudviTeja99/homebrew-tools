cask "wezterm" do
  version "20240203-110809,5046fc22"
  sha256 arm:          "e77388cad55f2e9da95a220a89206a6c58f865874a629b7c3ea3c162f5692224",
         intel:        "e77388cad55f2e9da95a220a89206a6c58f865874a629b7c3ea3c162f5692224",
         x86_64_linux: "34010a07076d2272c4d4f94b5e0dae608a679599e8d729446323f88f956c60f0"

  on_macos do
    url "https://github.com/wezterm/wezterm/releases/download/#{version.csv.first}-#{version.csv.second}/WezTerm-macos-#{version.csv.first}-#{version.csv.second}.zip"

    app "WezTerm-macos-#{version.csv.first}-#{version.csv.second}/WezTerm.app"
    %w[
      wezterm
      wezterm-gui
      wezterm-mux-server
      strip-ansi-escapes
    ].each do |tool|
      binary "#{appdir}/WezTerm.app/Contents/MacOS/#{tool}"
    end

    bash_completion "#{appdir}/WezTerm.app/Contents/Resources/shell-completion/bash", target: "wezterm"
    zsh_completion "#{appdir}/WezTerm.app/Contents/Resources/shell-completion/zsh", target: "_wezterm"
    fish_completion "#{appdir}/WezTerm.app/Contents/Resources/shell-completion/fish", target: "wezterm.fish"

    zap trash: [
      "~/.local/share/wezterm",
      "~/Library/Application Support/wezterm",
      "~/Library/Saved Application State/com.github.wez.wezterm.savedState",
    ]
  end
  on_linux do
    url "https://github.com/wezterm/wezterm/releases/download/#{version.csv.first}-#{version.csv.second}/WezTerm-#{version.csv.first}-#{version.csv.second}-Ubuntu20.04.AppImage"

    depends_on arch: :x86_64

    app_image "WezTerm-#{version.csv.first}-#{version.csv.second}-Ubuntu20.04.AppImage", target: "wezterm.AppImage"

    zap trash: [
      "~/.config/wezterm",
      "~/.local/share/wezterm",
    ]
  end

  name "WezTerm"
  desc "GPU-accelerated cross-platform terminal emulator and multiplexer"
  homepage "https://wezterm.org/"

  livecheck do
    url "https://github.com/wezterm/wezterm"
    regex(/^(\d+(?:[.-]\d+)+)-(\h+)$/i)
    strategy :github_latest do |json, regex|
      json["tag_name"]&.scan(regex)&.map { |match| "#{match[0]},#{match[1]}" }
    end
  end

  conflicts_with cask: "wezterm@nightly"
end
