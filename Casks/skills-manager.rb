cask "skills-manager" do
  version "1.44.0"
  sha256 arm:          "e53dbb8112895fc7e2765282e59f356153b0ea18f14b8c9dbd96a83aeec02dd2",
         intel:        "5fa346d734b2fa9b95aec678ee926a0b3d4eebd1994b2eee393040b46dd23367",
         arm64_linux:  "99f8f562b71461582c76b1dd66363ce333e3158f24a6c36be967e00028ea93ad",
         x86_64_linux: "4a2dddb4d67c674c0c4743d36e47837889826d7707498f0674f18b4ef00e68b2"

  on_macos do
    arch arm: "aarch64", intel: "x64"

    url "https://github.com/xingkongliang/skills-manager/releases/download/v#{version}/skills-manager_#{version}_#{arch}.dmg"

    app "skills-manager.app"

    zap trash: [
      "~/.skills-manager",
      "~/Library/Application Support/com.agentskills.desktop",
      "~/Library/Application Support/skills-manager",
      "~/Library/Caches/com.agentskills.desktop",
      "~/Library/Logs/com.agentskills.desktop",
      "~/Library/Preferences/com.agentskills.desktop.plist",
      "~/Library/WebKit/com.agentskills.desktop",
    ]
  end
  on_linux do
    on_arm do
      url "https://github.com/xingkongliang/skills-manager/releases/download/v#{version}/skills-manager_#{version}_aarch64.AppImage"
      app_image "skills-manager_#{version}_aarch64.AppImage", target: "skills-manager.AppImage"
    end
    on_intel do
      url "https://github.com/xingkongliang/skills-manager/releases/download/v#{version}/skills-manager_#{version}_amd64.AppImage"
      app_image "skills-manager_#{version}_amd64.AppImage", target: "skills-manager.AppImage"
    end

    zap trash: [
      "~/.cache/skills-manager",
      "~/.config/skills-manager",
    ]
  end

  name "Skills Manager"
  desc "Manage, sync, and organise AI agent skills across coding tools"
  homepage "https://github.com/xingkongliang/skills-manager"

  livecheck do
    url "https://github.com/xingkongliang/skills-manager"
    strategy :github_latest
  end

  auto_updates true
end
