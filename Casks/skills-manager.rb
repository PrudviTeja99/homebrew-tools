cask "skills-manager" do
  version "1.47.0"
  sha256 arm:          "9b307e4b6aec8270a88235eb3051f533bdf1db23fb0ce8f6a6baf1c353d19360",
         intel:        "999b6beb4ac4c8bbb7bad649cdbf99ae2ad9edd2fd0bd2db0c91733f23407615",
         arm64_linux:  "6504c91f8761d032c7a875dae4e8139cef5d1bb2d097126cf2c0c41c5ed858e8",
         x86_64_linux: "6649aea0621b46f8add0d161b1840eef906862688d37fd48a668ad92506b5937"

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
