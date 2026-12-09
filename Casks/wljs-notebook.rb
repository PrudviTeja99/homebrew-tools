cask "wljs-notebook" do
  version "3.3.0"
  sha256 arm:          "8ea909e53287cdeaa35d1f63ab80500b3f74db1e5124b02bf97292426ba7d994",
         intel:        "47f83d6fa0fc61e173cf1e6926c0efec2e069e1b091bc9518ae5108bed89c70c",
         arm64_linux:  "7e9bf4dfbd525ff01c71d137eacf6412bf0a9e090e7a947d87683a749a1c1e22",
         x86_64_linux: "95a49a8b76081b472263a1334fae9abc6e67dbd060dc8e0dcf0ba70bde99bcf1"

  on_macos do
    arch arm: "arm64", intel: "x64"

    url "https://github.com/JerryI/wolfram-js-frontend/releases/download/v#{version}/wljs-notebook-#{version}-#{arch}-macos.dmg"

    depends_on macos: :monterey

    app "WLJS Notebook.app"

    zap :not_required
  end
  on_linux do
    on_arm do
      url "https://github.com/WLJSTeam/wljs-notebook/releases/download/v#{version}/wljs-notebook-#{version}-arm64-gnulinux.AppImage"
      app_image "wljs-notebook-#{version}-arm64-gnulinux.AppImage", target: "wljs-notebook.AppImage"
    end
    on_intel do
      url "https://github.com/WLJSTeam/wljs-notebook/releases/download/v#{version}/wljs-notebook-#{version}-x86_64-gnulinux.AppImage"
      app_image "wljs-notebook-#{version}-x86_64-gnulinux.AppImage", target: "wljs-notebook.AppImage"
    end

    zap trash: [
      "~/.cache/wljs-notebook",
      "~/.config/wljs-notebook",
    ]
  end

  name "WLJS Notebook"
  desc "Javascript frontend for Wolfram Engine"
  homepage "https://jerryi.github.io/wljs-docs/"

  livecheck do
    url "https://github.com/JerryI/wolfram-js-frontend"
    strategy :github_latest
  end

  auto_updates true
end
