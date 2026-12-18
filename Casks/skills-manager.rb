cask "skills-manager" do
  version "1.46.0"
  sha256 arm:          "c360a4ebd11bafc17c2355e7448e83fc28608001ed6501b7f3436e7664a2cfbe",
         intel:        "cf934b44bcc7b8969d13d593c31da88daed2e746e857ebc926d8de85ab7bf596",
         arm64_linux:  "04d4c7fae447db3acabe6d97c48c5a27cd4a45ecd46ea7b495907459b83727d6",
         x86_64_linux: "38074486cb7b40e8e2cbd7f7034a07fbbbf14e9b55074bde356f0379a37dc0aa"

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
