cask "proxybridge" do
  on_macos do
    version "4.1.3,4.1.3_Macos"
    sha256 "e962f9288a186a0a0e2862d19d4ae39a21913e0ea99853017ecfd7ef43b320ac"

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

    version "4.1.0,4.1.0_Linux"
    sha256 arm64_linux:  "e12f1c04391882f7e9b2cb5e3f6aa4893c5f2e6899f0afc9c912e585b21a08b8",
           x86_64_linux: "761fa0bdcf58c5ece01747321ded7a7cae457f4db4adabde258d0f29c679bb8f"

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
