cask "stability-matrix" do
  version "2.17.0"
  sha256 arm:          "3301b7efae60ac96ccf51600f016a03a1e6ebc0843e2aea7f66b66d70d188565",
         x86_64_linux: "addfa2b8779c7aa4dc75dc2df82bc3eee88c90cb8a7fa4dfe13afe03fa60183b"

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
