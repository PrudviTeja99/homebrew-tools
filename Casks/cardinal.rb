cask "cardinal" do
  version "26.02"
  sha256 arm:          "5f62f020aab3987aea4bf7bfde4caf09b4c41ab555f485c0e7ebf46944bdb415",
         intel:        "5f62f020aab3987aea4bf7bfde4caf09b4c41ab555f485c0e7ebf46944bdb415",
         arm64_linux:  "b36b6d5b04e55bb808bc4b99ac3e08007b1dc48df7e75dbda25664ab974f7a98",
         x86_64_linux: "657df0beeec04184de7359cbd3e173a36eeab78077e1e26da81405632f98ec25"

  on_macos do
    url "https://github.com/DISTRHO/Cardinal/releases/download/#{version}/Cardinal-macOS-universal-#{version}.pkg"

    pkg "Cardinal-macOS-universal-#{version}.pkg"

    uninstall pkgutil: [
      "studio.kx.distrho.cardinal.resources",
      "studio.kx.distrho.plugins.cardinal.clapbundles",
      "studio.kx.distrho.plugins.cardinal.components",
      "studio.kx.distrho.plugins.cardinal.jack",
      "studio.kx.distrho.plugins.cardinal.lv2bundles",
      "studio.kx.distrho.plugins.cardinal.native",
      "studio.kx.distrho.plugins.cardinal.vst2bundles",
      "studio.kx.distrho.plugins.cardinal.vst3bundles",
    ]

    zap :not_required
  end
  on_linux do
    arch arm: "aarch64", intel: "x86_64"

    url "https://github.com/DISTRHO/Cardinal/releases/download/#{version}/Cardinal-linux-#{arch}-#{version}.tar.gz"

    binary "CardinalNative", target: "cardinal"
    binary "CardinalJACK", target: "cardinal-jack"
    artifact "Cardinal.clap", target: "~/.clap/Cardinal.clap"
    artifact "Cardinal.lv2", target: "~/.lv2/Cardinal.lv2"
    artifact "CardinalFX.lv2", target: "~/.lv2/CardinalFX.lv2"
    artifact "CardinalMini.lv2", target: "~/.lv2/CardinalMini.lv2"
    artifact "CardinalSynth.lv2", target: "~/.lv2/CardinalSynth.lv2"
    artifact "Cardinal.vst", target: "~/.vst/Cardinal.vst"
    artifact "Cardinal.vst3", target: "~/.vst3/Cardinal.vst3"
    artifact "CardinalFX.vst3", target: "~/.vst3/CardinalFX.vst3"
    artifact "CardinalSynth.vst3", target: "~/.vst3/CardinalSynth.vst3"

    postflight_steps do
      mkdir_p ".local/share/applications", base: :home
      mkdir_p ".local/share/icons/hicolor/256x256/apps", base: :home
      if_path_exists(
        "{{HOMEBREW_PREFIX}}/Homebrew/Library/Taps/prudviteja99/homebrew-tools/icons/cardinal.png",
      ) do
        copy "{{HOMEBREW_PREFIX}}/Homebrew/Library/Taps/prudviteja99/homebrew-tools/icons/cardinal.png",
             ".local/share/icons/hicolor/256x256/apps/cardinal.png",
             target_base: :home
      end
      write_file ".local/share/applications/cardinal.desktop", <<~EOS, base: :home
        [Desktop Entry]
        Version=1.0
        Type=Application
        Name=Cardinal
        Comment=Virtual modular synthesiser plugin
        Exec={{HOMEBREW_PREFIX}}/bin/cardinal %U
        Icon=cardinal
        Terminal=false
        Categories=AudioVideo;Audio;Music;Synthesizer;
        StartupWMClass=Cardinal
      EOS
    end

    uninstall_postflight_steps do
      remove ".local/share/applications/cardinal.desktop", base: :home
      remove ".local/share/icons/hicolor/256x256/apps/cardinal.png", base: :home
    end

    zap trash: [
      "~/.clap",
      "~/.config/Cardinal",
      "~/.lv2",
      "~/.vst",
      "~/.vst3",
    ]
  end

  name "Cardinal"
  desc "Virtual modular synthesiser plugin"
  homepage "https://github.com/DISTRHO/Cardinal"

  livecheck do
    url "https://github.com/DISTRHO/Cardinal"
    strategy :github_latest
  end
end
