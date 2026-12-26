cask "stability-matrix" do
  version "2.17.1"
  sha256 arm:          "8791f16cfd30d92b51978ecf5daff5e509d010a0ea36d177409e2fb4842c1b47",
         x86_64_linux: "0c651bcad91bfaf835cea9a25e55bbc386c84f403de280d42239ffa206ca8cd8"

  on_macos do
    url "https://github.com/LykosAI/StabilityMatrix/releases/download/v#{version}/StabilityMatrix-macos-arm64.dmg"

    livecheck do
      url "https://cdn.lykos.ai/update-v3.json"
      strategy :json do |json|
        json.dig("updates", "stable", "macos-arm64", "version")
      end
    end

    depends_on arch: :arm64
    depends_on macos: :monterey

    app "Stability Matrix.app"

    zap trash: "~/Library/Application Support/StabilityMatrix"
  end
  on_linux do
    url "https://github.com/LykosAI/StabilityMatrix/releases/download/v#{version}/StabilityMatrix-linux-x64.zip"

    livecheck do
      url "https://cdn.lykos.ai/update-v3.json"
      strategy :json do |json|
        json.dig("updates", "stable", "linux-x64", "version")
      end
    end

    depends_on arch: :x86_64

    app_image "StabilityMatrix.AppImage", target: "stability-matrix.AppImage"

    zap trash: [
      "~/.config/StabilityMatrix",
      "~/.local/share/StabilityMatrix",
    ]
  end

  name "Stability Matrix"
  desc "Package manager and inference UI for Stable Diffusion"
  homepage "https://github.com/LykosAI/StabilityMatrix"

  auto_updates true
end
