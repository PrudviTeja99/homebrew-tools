cask "agent-orchestrator" do
  version "0.16.3"
  sha256 arm:          "d3c3bdbcad4a107d1a612176da1f1bdfaec4983e765bf516660f7ae1db32631a",
         intel:        "036002bdc1cef822af408007f0e97775a87b1585200ae2e5731533c539b8e881",
         x86_64_linux: "4a99afaf782cb779210c9a080b549c27023dc61360d550c4e196e1a8e7bb671c"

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
