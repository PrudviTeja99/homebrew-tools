cask "incy" do
  version "3.9.9"
  sha256 arm:          :no_check, # required as upstream package is updated in-place
         intel:        :no_check,
         arm64_linux:  "2c2f0b95604638ef08e1ba02ed1ec555f428d21b12d8e10e69a06093a805ed04",
         x86_64_linux: "0b7dcd01685ae83bba811240fda0c2db9775ae2022747cadad4ee6f171777890"

  on_macos do
    arch arm: "arm64", intel: "intel"

    url "https://github.com/INCY-DEV/incy-platforms/releases/download/desktop-v#{version}/incy-macos-#{arch}.dmg"

    depends_on macos: :ventura

    app "INCY.app"

    uninstall quit:   "llc.itdev.incy",
              delete: [
                "/etc/sudoers.d/incy",
                "/usr/local/bin/incy-helper",
              ]

    zap trash: [
      "~/Library/Application Support/incy",
      "~/Library/Caches/incy",
      "~/Library/Preferences/llc.itdev.incy.plist",
    ]
  end
  on_linux do
    arch arm: "arm64", intel: "x64"

    url "https://github.com/INCY-DEV/incy-platforms/releases/download/desktop-v#{version}/incy-linux-#{arch}-portable.zip"

    binary "incy/bin/incy"
    artifact "incy/lib/incy.png",
             target: "~/.local/share/icons/hicolor/256x256/apps/incy.png"

    postflight_steps do
      mkdir_p ".local/share/applications", base: :home
      write_file ".local/share/applications/incy.desktop", <<~EOS, base: :home
        [Desktop Entry]
        Version=1.0
        Type=Application
        Name=INCY
        Comment=Proxy client
        Exec={{HOMEBREW_PREFIX}}/bin/incy %U
        Icon=incy
        Terminal=false
        Categories=Network;Utility;
        StartupWMClass=incy
      EOS
    end

    uninstall_postflight_steps do
      remove ".local/share/applications/incy.desktop", base: :home
    end

    zap trash: [
      "~/.cache/incy",
      "~/.cache/JNA",
      "~/.config/incy",
      "~/.config/mimeapps.list",
      "~/.local/share/incy",
    ]
  end

  name "INCY"
  desc "Proxy client"
  homepage "https://incy.cc/"

  livecheck do
    url "https://github.com/INCY-DEV/incy-platforms"
    regex(/Desktop\s+\**v?(\d+(?:\.\d+)+)\**/i)
    strategy :github_latest do |json, regex|
      json["body"]&.[](regex, 1)
    end
  end
end
