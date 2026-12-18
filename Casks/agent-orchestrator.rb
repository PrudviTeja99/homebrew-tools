cask "agent-orchestrator" do
  version "0.16.1"
  sha256 arm:          "550da8e3a3944ca67e53abe28b5d83d31aa1bb9a733581a47f692dda133286b8",
         intel:        "686fe010ecb8d1f6c0dc72df22d50e551702f8839c656f33496df771d659fe5f",
         x86_64_linux: "514a739aa29c80af80d2dcedb75fff7372742bb314b056a89a6745aa03af8ff6"

  on_macos do
    arch arm: "arm64", intel: "x64"

    url "https://github.com/OrchestratorInc/agent-orchestrator/releases/download/v#{version}/Agent.Orchestrator-darwin-#{arch}-#{version}.zip"

    depends_on macos: :ventura

    app "Agent Orchestrator.app"
    binary "#{appdir}/Agent Orchestrator.app/Contents/Resources/daemon/ao"

    uninstall quit: "dev.agent-orchestrator.desktop"

    zap trash: [
          "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/dev.agent-orchestrator.desktop.sfl*",
          "~/Library/Caches/agent-orchestrator-updater",
          "~/Library/Preferences/dev.agent-orchestrator.desktop.plist",
          "~/Library/Saved Application State/dev.agent-orchestrator.desktop.savedState",
        ],
        rmdir: "~/.ao"
  end
  on_linux do
    url "https://github.com/OrchestratorInc/agent-orchestrator/releases/download/v#{version}/agent-orchestrator-linux-x64.AppImage"

    depends_on arch: :x86_64

    app_image "agent-orchestrator-linux-x64.AppImage", target: "agent-orchestrator.AppImage"

    zap trash: [
      "~/.cache/agent-orchestrator",
      "~/.config/agent-orchestrator",
    ]
  end

  name "Agent Orchestrator"
  name "Orchestrator"
  desc "Supervisor for coding agents running in parallel Git worktrees"
  homepage "https://orchestrator.inc/"

  livecheck do
    url "https://github.com/OrchestratorInc/agent-orchestrator"
    strategy :github_latest
  end

  auto_updates true
end
