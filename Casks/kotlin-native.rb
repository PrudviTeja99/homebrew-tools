cask "kotlin-native" do
  version "2.5.0"
  sha256 arm:          "70c5e9fd067b3f687ab9f176842b353972cbd675945cf2ed4a1f298c21112d19",
         x86_64_linux: "1f45603592211f0bd5c23d31f9846625de4bc16a68c7c50011e2e1a82782c253"

  on_macos do
    url "https://github.com/JetBrains/kotlin/releases/download/v#{version}/kotlin-native-prebuilt-macos-aarch64-#{version}.tar.gz"

    depends_on arch: :arm64

    binary "kotlin-native-prebuilt-macos-aarch64-#{version}/bin/cinterop"
    binary "kotlin-native-prebuilt-macos-aarch64-#{version}/bin/generate-platform"
    binary "kotlin-native-prebuilt-macos-aarch64-#{version}/bin/klib"
    binary "kotlin-native-prebuilt-macos-aarch64-#{version}/bin/konan-lldb"
    binary "kotlin-native-prebuilt-macos-aarch64-#{version}/bin/konanc"
    binary "kotlin-native-prebuilt-macos-aarch64-#{version}/bin/kotlinc-native"
    binary "kotlin-native-prebuilt-macos-aarch64-#{version}/bin/run_konan"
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
