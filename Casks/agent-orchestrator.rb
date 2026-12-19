cask "agent-orchestrator" do
  version "0.16.2"
  sha256 arm:          "b6ec2ce5da8ab05175e31b8f7de26f4e886b3c10dfff46d44582a19dd8d8746f",
         intel:        "cd0b9c6350c6f11c9f062c15d77febed58a1c8dbcec693ff6305f4872dfa873c",
         x86_64_linux: "9dd56189d20fc16332d52532d3025e46375b39bdd7c2a9be09bff8a067127c7e"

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
