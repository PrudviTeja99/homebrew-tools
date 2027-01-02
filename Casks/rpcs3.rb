cask "rpcs3" do
  version "0.0.44,20821,b14e9594b1de845b1e6aa3f944da60d43c299305"
  short_commit = version.csv.third[0, 8]
  sha256 arm:          "d2da130796ef2c72f58d31ef087041cde79a203895ffb10a8b664dd3446fb099",
         intel:        "ff2d66725dc24c408b9052c1db5b8441486eb2257b0d57c2bb8341cc3006935c",
         arm64_linux:  "a45f9101e207aab4dffb3ef663b8a031bd4d3e99285b0bc45fa8a46f1b09500d",
         x86_64_linux: "de828d0b1dfcf729939a0b6376e10504a18a5af883af3610dce55fd8a6e79707"

  on_macos do
    on_arm do
      url "https://github.com/RPCS3/rpcs3-binaries-mac-arm64/releases/download/build-#{version.csv.third}/rpcs3-v#{version.csv.first}-#{version.csv.second}-#{short_commit}_macos_aarch64.7z"
    end
    on_intel do
      url "https://github.com/RPCS3/rpcs3-binaries-mac/releases/download/build-#{version.csv.third}/rpcs3-v#{version.csv.first}-#{version.csv.second}-#{short_commit}_macos.7z"
    end

    depends_on macos: :sequoia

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
