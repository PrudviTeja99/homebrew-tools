cask "rpcs3" do
  version "0.0.44,20696,22cd02d67cdbf9ad204a6b89f90e83d2dd4d0594"
  short_commit = version.csv.third[0, 8]
  sha256 arm:          "276c0fdf61b90c56f62e5a8840001c8086ed1c88cb9e4454787762df4c437312",
         intel:        "1c733d18f02ac9c579273e722b8b5590dfb1c40082deda59fd485ee9a505ee97",
         arm64_linux:  "55bbadf19383b98de0ecfdf6cfa1baca9f40b0d2f920afb425e08beace87ed70",
         x86_64_linux: "bcc1b67d2420bafcfdb8c5800c68f192c10a7c733cba25513b0a277f5f0d76a0"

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
