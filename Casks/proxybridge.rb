cask "proxybridge" do
  on_macos do
    version "4.4.0,4.4.0_Macos"
    sha256 "53c6996c6e86bfc94ef892ac6f72061cb49453d1a6e20ca988695b6ea16efc6b"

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

    depends_on macos: :sequoia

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

    version "4.2.1,4.2.1_Linux"
    sha256 arm64_linux:  "cb4f0d22fef5b4df047115db4a67964973f95a273dcb23b79031d2fe2ba4384f",
           x86_64_linux: "d90f72c2e0a9a52cd6fd9a7759f0c6a8069e57c40b84fb4e452b62d388813662"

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

    preflight_steps do
      inreplace "proxybridge.desktop",
                "Exec=/usr/local/bin/ProxyBridgeGUI",
                "Exec={{HOMEBREW_PREFIX}}/bin/ProxyBridgeGUI"
    end

    zap trash: "~/.config/ProxyBridge"
  end

  name "ProxyBridge"
  desc "Proxy client with per-application traffic routing rules"
  homepage "https://proxybridge.interceptsuite.com/"
end
