cask "skills-manager" do
  version "1.51.0"
  sha256 arm:          "fecca42a3b8796e5e81eec3423a7dd6d8a2d58ad05e3b92ead2592abf768e4a3",
         intel:        "b165a94ef791051ace60338a83304715a166d4786b9303f7230a0c7fdc46c3d0",
         arm64_linux:  "f569f9e3fb6aa83ecea4d2b70e5130b624f5696680d815dffcc5f1fed3f7d77d",
         x86_64_linux: "a2b3e4f3841a9387e11673ef195a5da850221b60314c96c21dcb0604a360a593"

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
