cask "hdfview" do
  version "3.5.0"
  sha256 arm:          "3bf23866c99e9baf85b32e31fd89386a593ee782a5e5a4170162d266f83a2c1b",
         intel:        "e5b02e5af56b8d641722acab4ae258020877774a1ad6f914cfa6f439bc831815",
         x86_64_linux: "83cb7279d8a39091261ce16e0f7515852ec644baeaece9f731cf2bcc8baf99a4"

  on_macos do
    arch arm: "arm64", intel: "x86_64"

    url "https://github.com/HDFGroup/hdfview/releases/download/v#{version}/HDFView-#{version}App-Darwin-#{arch}.tar.gz"

    app "HDFView.app"

    zap trash: [
      "~/.hdfview*",
      "~/Library/Preferences/hdf.view.plist",
      "~/Library/Preferences/HDFView.hdfgroup.org.plist",
      "~/Library/Saved Application State/hdf.view.savedState",
    ]
  end
  on_linux do
    url "https://github.com/HDFGroup/hdfview/releases/download/v#{version}/HDFView-#{version}App-Linux.tar.gz"

    depends_on arch: :x86_64

    binary "HDFView/bin/HDFView", target: "hdfview"
    artifact "HDFView/lib/HDFView.png",
             target: "~/.local/share/icons/hicolor/256x256/apps/hdfview.png"

    postflight_steps do
      mkdir_p ".local/share/applications", base: :home
      write_file ".local/share/applications/hdfview.desktop", <<~EOS, base: :home
        [Desktop Entry]
        Version=1.0
        Type=Application
        Name=HDFView
        Comment=Tool for browsing and editing HDF files
        Exec={{HOMEBREW_PREFIX}}/bin/hdfview %f
        Icon=hdfview
        Terminal=false
        Categories=Science;Education;
        StartupWMClass=hdf-view-HDFView
      EOS
    end

    uninstall_postflight_steps do
      remove ".local/share/applications/hdfview.desktop", base: :home
    end

    zap trash: [
      "~/.cache/glycin",
      "~/.hdfview*",
      "~/.hdfview3.5.0",
      "~/.swt",
    ]
  end

  name "HDFView"
  desc "Tool for browsing and editing HDF files"
  homepage "https://www.hdfgroup.org/download-hdfview/"

  livecheck do
    url "https://github.com/HDFGroup/hdfview"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
    strategy :git do |tags, regex|
      tags.filter_map do |tag|
        match = tag.match(regex)
        next if match.blank? || match[1].split(".").include?("99")

        match[1]
      end
    end
  end
end
