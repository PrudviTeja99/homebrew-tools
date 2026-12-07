cask "podman-desktop" do
  arch arm: "arm64", intel: "x64"
  os macos: "dmg", linux: "tar.gz"

  version "1.31.0"
  sha256 arm:          "ac35c0adf00c526852a6a5dfe4838eaad5b3413262452dbb31b6dededa5cf596",
         intel:        "4f5f4bfd55d187de364b6b5691d3069fa3de62e230bf1dc9d618388fef8e9e47",
         arm64_linux:  "6eaecf04899a858ca81e769298e7c928080335bff5834bfef07dd7f553035d5f",
         x86_64_linux: "9805871c4a5e4124b1bc0a7a7e411c2814214751a9dc7054d908add9ed405aa8"

  on_macos do
    depends_on macos: :ventura

    app "Podman Desktop.app"

    uninstall quit:  "io.podmandesktop.PodmanDesktop",
              trash: "~/Library/LaunchAgents/io.podman_desktop.PodmanDesktop.plist"

    zap trash: [
      "~/.local/share/containers/podman-desktop",
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/io.podmandesktop.podmandesktop.sfl*",
      "~/Library/Application Support/Podman Desktop",
      "~/Library/Preferences/io.podmandesktop.PodmanDesktop.plist",
      "~/Library/Saved Application State/io.podmandesktop.PodmanDesktop.savedState",
    ]
  end
  on_linux do
    binary "podman-desktop-#{version}-#{arch}/podman-desktop"

    postflight_steps do
      mkdir_p ".local/share/applications", base: :home
      mkdir_p ".local/share/icons/hicolor/256x256/apps", base: :home
      if_path_exists(
        "{{HOMEBREW_PREFIX}}/Homebrew/Library/Taps/prudviteja99/homebrew-tools/icons/podman-desktop.png",
      ) do
        copy "{{HOMEBREW_PREFIX}}/Homebrew/Library/Taps/prudviteja99/homebrew-tools/icons/podman-desktop.png",
             ".local/share/icons/hicolor/256x256/apps/podman-desktop.png",
             target_base: :home
      end
      write_file ".local/share/applications/podman-desktop.desktop", <<~EOS, base: :home
        [Desktop Entry]
        Version=1.0
        Type=Application
        Name=Podman Desktop
        Comment=Browse, manage, inspect containers and images
        Exec={{HOMEBREW_PREFIX}}/bin/podman-desktop %U
        Icon=podman-desktop
        Terminal=false
        Categories=Development;Utility;
        StartupWMClass=Podman Desktop
      EOS
    end

    uninstall_postflight_steps do
      remove ".local/share/applications/podman-desktop.desktop", base: :home
      remove ".local/share/icons/hicolor/256x256/apps/podman-desktop.png", base: :home
    end

    zap trash: [
      "~/.config/containers",
      "~/.config/mimeapps.list",
      "~/.config/Podman Desktop",
      "~/.local/share/containers",
      "~/.local/share/containers/podman-desktop",
    ]
  end

  url "https://github.com/podman-desktop/podman-desktop/releases/download/v#{version}/podman-desktop-#{version}-#{arch}.#{os}"
  name "Podman Desktop"
  desc "Browse, manage, inspect containers and images"
  homepage "https://podman-desktop.io/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
end
