cask "rpcs3" do
  version "0.0.44,20816,726ef09504caf7c6f39311bfaccc845e7862b69b"
  short_commit = version.csv.third[0, 8]
  sha256 arm:          "b6c65f3909768f375541371e701cf2222f1dec7ce7fb5cf94891548c0c1d28fc",
         intel:        "4121e7de833db19f38d2dd6c91156668827d34e2d764302a84dfa711f58d502a",
         arm64_linux:  "3c993f67041396807e25bb8684b751e6db99ea5a064bbe946b526da7da1464e2",
         x86_64_linux: "80b9ca267adb17f07c9462c6bfabbeba345f188804faef06827b76afff32c785"

  on_macos do
    on_arm do
      url "https://github.com/RPCS3/rpcs3-binaries-mac-arm64/releases/download/build-#{version.csv.third}/rpcs3-v#{version.csv.first}-#{version.csv.second}-#{short_commit}_macos_aarch64.7z"
    end
    on_intel do
      url "https://github.com/RPCS3/rpcs3-binaries-mac/releases/download/build-#{version.csv.third}/rpcs3-v#{version.csv.first}-#{version.csv.second}-#{short_commit}_macos.7z"
    end

    app "RPCS3.app"

    uninstall quit: "net.rpcs3.rpcs3"

    zap trash: [
      "~/Library/Application Support/rpcs3",
      "~/Library/Preferences/net.rpcs3.rpcs3.plist",
      "~/Library/Saved Application State/net.rpcs3.rpcs3.savedState",
    ]
  end
  on_linux do
    on_arm do
      url "https://github.com/RPCS3/rpcs3-binaries-linux-arm64/releases/download/build-#{version.csv.third}/rpcs3-v#{version.csv.first}-#{version.csv.second}-#{short_commit}_linux_aarch64.AppImage"

      app_image "rpcs3-v#{version.csv.first}-#{version.csv.second}-#{short_commit}_linux_aarch64.AppImage",
                target: "rpcs3.AppImage"
    end
    on_intel do
      url "https://github.com/RPCS3/rpcs3-binaries-linux/releases/download/build-#{version.csv.third}/rpcs3-v#{version.csv.first}-#{version.csv.second}-#{short_commit}_linux64.AppImage"

      app_image "rpcs3-v#{version.csv.first}-#{version.csv.second}-#{short_commit}_linux64.AppImage",
                target: "rpcs3.AppImage"
    end

    zap trash: [
      "~/.cache/rpcs3",
      "~/.config/rpcs3",
    ]
  end

  name "RPCS3"
  desc "PlayStation 3 emulator"
  homepage "https://rpcs3.net/"

  livecheck do
    url "https://github.com/RPCS3/rpcs3-binaries-linux"
    regex(/rpcs3-v(\d+(?:\.\d+)+)-(\d+)-([0-9a-f]+)_linux64\.AppImage/i)
    strategy :github_latest do |json, regex|
      tag_hash = json["tag_name"]&.delete_prefix("build-")
      next if tag_hash.blank?

      json["assets"]&.filter_map do |asset|
        match = asset["name"]&.match(regex)
        next if match.blank?

        "#{match[1]},#{match[2]},#{tag_hash}"
      end
    end
  end
end
