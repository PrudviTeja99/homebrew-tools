cask "skills-manager" do
  version "1.49.0"
  sha256 arm:          "eebdc6d16a6d2367c37b9d89234b3fc72fe7b856382f0fc70cc3c4a9f3a910c7",
         intel:        "404e1ed581a954d26d378b82f652b45e6ae11b3a0b525386ce37d16824ae53f1",
         arm64_linux:  "0aa26b0e7d8d623f9be315d3a0f2068bf7041bba2468d79b55c8776106fb4954",
         x86_64_linux: "e6173f52a3e35ec36e57bd059bc5fa1f7d81a813d093470f3b793ea16e85c410"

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
