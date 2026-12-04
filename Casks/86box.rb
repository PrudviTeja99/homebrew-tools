cask "86box" do
  version "6.0,9001"
  sha256 arm:          "fc66fc97225012af20145ae04193911bbf689fc75f89590774a904483140a5a9",
         intel:        "fc66fc97225012af20145ae04193911bbf689fc75f89590774a904483140a5a9",
         arm64_linux:  "da1f0c733d7a35059f153398d9978574d38e80019256b336dda9aaca9453a143",
         x86_64_linux: "535d3c329f8c32b601103970c86d80aa80298f345452c3524ea2f433624727a4"

  on_macos do
    url "https://github.com/86Box/86Box/releases/download/v#{version.csv.first}/86Box-macOS-x86_64+arm64-b#{version.csv.second}.zip"

    app "86Box.app"

    zap :not_required
  end
  on_linux do
    on_arm do
      url "https://github.com/86Box/86Box/releases/download/v#{version.csv.first}/86Box-NDR-Linux-arm64-b#{version.csv.second}.AppImage"
      app_image "86Box-NDR-Linux-arm64-b#{version.csv.second}.AppImage", target: "86box.AppImage"
    end
    on_intel do
      url "https://github.com/86Box/86Box/releases/download/v#{version.csv.first}/86Box-Linux-x86_64-b#{version.csv.second}.AppImage"
      app_image "86Box-Linux-x86_64-b#{version.csv.second}.AppImage", target: "86box.AppImage"
    end

    zap trash: [
      "~/.cache/86box",
      "~/.config/86box",
    ]
  end

  name "86Box"
  desc "Emulator of x86-based machines based on PCem"
  homepage "https://86box.net/"

  livecheck do
    url "https://github.com/86Box/86Box"
    regex(/^86Box[._-]macOS[._-]x86_64\+arm64[._-]b(\d+)\.zip$/i)
    strategy :github_latest do |json, regex|
      version = json["tag_name"]&.sub(/^v/i, "")
      next if version.blank?

      json["assets"]&.map do |asset|
        match = asset["name"]&.match(regex)
        next if match.blank?

        "#{version},#{match[1]}"
      end
    end
  end
end
