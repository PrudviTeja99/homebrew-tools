cask "proxybridge" do
  on_macos do
    version "4.3.0,4.3.0_Macos"
    sha256 "acc5c06c8a06ebe8d7ef99d3472bc0dbc2e15e7651c7a1191de81af668e457d2"

    release_version = version.csv.second || version.csv.first
    url "https://github.com/InterceptSuite/ProxyBridge/releases/download/v#{release_version}/ProxyBridge-v#{version.csv.first}-Universal-Installer.pkg"

    livecheck do
      url "https://download.interceptsuite.com/proxybridge.json"
      regex(%r{/download/v?([^/]+)/}i)
      strategy :json do |json|
        ver = json.dig("macos", "version")
        next unless ver

        tag = json.dig("macos", "download")&.[](regex, 1)
        next unless tag

        [ver, tag].uniq.join(",")
      end
    end

    depends_on macos: :ventura

    pkg "ProxyBridge-v#{version.csv.first}-Universal-Installer.pkg"

    uninstall quit:    "com.interceptsuite.ProxyBridge",
              pkgutil: "com.interceptsuite.ProxyBridge"

    zap trash: [
      "~/Library/Caches/com.interceptsuite.ProxyBridge",
      "~/Library/Containers/com.interceptsuite.ProxyBridge",
      "~/Library/Containers/com.interceptsuite.ProxyBridge.extension",
      "~/Library/Group Containers/group.com.interceptsuite.ProxyBridge",
      "~/Library/Preferences/com.interceptsuite.ProxyBridge.plist",
    ]
  end
  on_linux do
    arch arm: "arm64", intel: "x64"

    version "4.2.0,4.2.0_Linux"
    sha256 arm64_linux:  "df40fb79790a54d32905ebaa27808134d038d9a5faffcd0d093226b5fec147e5",
           x86_64_linux: "9c626e48cbff17f4ba68fa98af4f340ddae48bd2541745d1c9c02acb915e191d"

    release_version = version.csv.second || version.csv.first
    url "https://github.com/InterceptSuite/ProxyBridge/releases/download/v#{release_version}/ProxyBridge-Linux-#{arch}-v#{release_version}.tar.gz"

    livecheck do
      url "https://download.interceptsuite.com/proxybridge.json"
      regex(%r{/download/v?([^/]+)/}i)
      strategy :json do |json|
        ver = json.dig("linux", "version")
        next unless ver

        tag = json.dig("linux", "download")&.[](regex, 1)
        next unless tag

        [ver, tag].uniq.join(",")
      end
    end

    binary "ProxyBridge", target: "proxybridge"
    binary "ProxyBridgeGUI"
    artifact "proxybridge-256.png",
             target: "~/.local/share/icons/hicolor/256x256/apps/proxybridge.png"
    artifact "proxybridge.desktop",
             target: "~/.local/share/applications/proxybridge.desktop"

    postflight_steps do
      inreplace ".local/share/applications/proxybridge.desktop",
                "Exec=/usr/local/bin/ProxyBridgeGUI",
                "Exec={{HOMEBREW_PREFIX}}/bin/ProxyBridgeGUI",
                base: :home
    end

    zap trash: "~/.config/ProxyBridge"
  end

  name "ProxyBridge"
  desc "Proxy client with per-application traffic routing rules"
  homepage "https://proxybridge.interceptsuite.com/"
end
