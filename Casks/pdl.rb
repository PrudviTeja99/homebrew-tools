cask "pdl" do
  version "0.9.3"
  sha256 arm:          "e01c41cb198f05dec7c3fb08b479ae50ee90e385406c1b95561f55d400bf76d9",
         intel:        "e01c41cb198f05dec7c3fb08b479ae50ee90e385406c1b95561f55d400bf76d9",
         arm64_linux:  "cb21f2e2060eeb08e75d9798231022bb26319bc173eeb90d8d9a633b034632ff",
         x86_64_linux: "cae2f0970002d68f10ea0cc82c788fa66551614acd3b312af7c3916b397a19c3"

  on_macos do
    url "https://github.com/IBM/prompt-declaration-language/releases/download/v#{version}/PDL_#{version}_universal.dmg"

    app "PDL.app"

    zap :not_required
  end
  on_linux do
    on_arm do
      url "https://github.com/IBM/prompt-declaration-language/releases/download/v#{version}/PDL_#{version}_aarch64.AppImage"
      app_image "PDL_#{version}_aarch64.AppImage", target: "pdl.AppImage"
    end
    on_intel do
      url "https://github.com/IBM/prompt-declaration-language/releases/download/v#{version}/PDL_#{version}_amd64.AppImage"
      app_image "PDL_#{version}_amd64.AppImage", target: "pdl.AppImage"
    end

    zap trash: [
      "~/.cache/pdl",
      "~/.config/pdl",
    ]
  end

  name "PDL"
  desc "Declarative language for creating reliable, composable LLM prompts"
  homepage "https://ibm.github.io/prompt-declaration-language/"

  livecheck do
    url "https://github.com/IBM/prompt-declaration-language"
    strategy :github_latest
  end
end
