cask "kotlin-native" do
  version "2.4.21"
  sha256 arm:          "bf4edb526d91e17d0862102f69250525d788e79011f86c2c64362749adf260ae",
         intel:        "741799f163ad240f7fe54fae5334490c5a8a8fca9b9e9d39495db497b4f1763c",
         x86_64_linux: "4935d8c8da90a2d2a8ff51da7d2c264c0d6026e1d35a8f169e218d9209965678"

  on_macos do
    arch arm: "aarch64", intel: "x86_64"

    url "https://github.com/JetBrains/kotlin/releases/download/v#{version}/kotlin-native-prebuilt-macos-#{arch}-#{version}.tar.gz"

    binary "kotlin-native-prebuilt-macos-#{arch}-#{version}/bin/cinterop"
    binary "kotlin-native-prebuilt-macos-#{arch}-#{version}/bin/generate-platform"
    binary "kotlin-native-prebuilt-macos-#{arch}-#{version}/bin/klib"
    binary "kotlin-native-prebuilt-macos-#{arch}-#{version}/bin/konan-lldb"
    binary "kotlin-native-prebuilt-macos-#{arch}-#{version}/bin/konanc"
    binary "kotlin-native-prebuilt-macos-#{arch}-#{version}/bin/kotlinc-native"
    binary "kotlin-native-prebuilt-macos-#{arch}-#{version}/bin/run_konan"
  end
  on_linux do
    url "https://github.com/JetBrains/kotlin/releases/download/v#{version}/kotlin-native-prebuilt-linux-x86_64-#{version}.tar.gz"

    depends_on arch: :x86_64

    binary "kotlin-native-prebuilt-linux-x86_64-#{version}/bin/cinterop"
    binary "kotlin-native-prebuilt-linux-x86_64-#{version}/bin/generate-platform"
    binary "kotlin-native-prebuilt-linux-x86_64-#{version}/bin/klib"
    binary "kotlin-native-prebuilt-linux-x86_64-#{version}/bin/konan-lldb"
    binary "kotlin-native-prebuilt-linux-x86_64-#{version}/bin/konanc"
    binary "kotlin-native-prebuilt-linux-x86_64-#{version}/bin/kotlinc-native"
    binary "kotlin-native-prebuilt-linux-x86_64-#{version}/bin/run_konan"
  end

  name "Kotlin Native"
  desc "LLVM backend for Kotlin"
  homepage "https://kotlinlang.org/docs/reference/native-overview.html"

  livecheck do
    url "https://github.com/JetBrains/kotlin"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  zap :not_required

  caveats do
    depends_on_java "6+"
  end
end
