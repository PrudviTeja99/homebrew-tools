cask "blender" do
  arch arm: "arm64", intel: "x64"

  on_macos do
    on_arm do
      version "5.3.0"
      sha256 "2d802b54766741e612cead50b03ebbc8eb64dadc71eda932573d256b8a784720"

      livecheck do
        url "https://download.blender.org/release/"
        regex(/href=.*?blender[._-]v?(\d+(?:\.\d+)+)(?:[._-]macos)?[._-]#{arch}\.dmg/i)
        strategy :page_match do |page, regex|
          major_minor_versions =
            page.scan(%r{href=["']?[^"' >]*?Blender[._-]?v?(\d+(?:\.\d+)+)/?["' >]}i)
                .flatten
                .uniq
                .sort_by { |v| Version.new(v) }
          next if major_minor_versions.blank?

          directory_page = Homebrew::Livecheck::Strategy.page_content(
            URI.join(@url, "Blender#{major_minor_versions.last}/").to_s,
          )[:content]
          next if directory_page.blank?

          directory_page.scan(regex).map { |match| match[0] }
        end
      end
    end

    on_intel do
      version "4.5.17"
      sha256 "52aacbe2adcde47d49634e48ae8097eab740a5522fb2c5ab76721753cb92cbba"

      livecheck do
        url "https://download.blender.org/release/Blender4.5/"
        regex(/href=.*?blender[._-]v?(\d+(?:\.\d+)+)(?:[._-]macos)?[._-]#{arch}\.dmg/i)
      end

      deprecate! date: "2027-07-01", because: :discontinued
    end
    url "https://download.blender.org/release/Blender#{version.major_minor}/blender-#{version}-macos-#{arch}.dmg"

    depends_on macos: :ventura

    app "Blender.app"
    command_wrapper "blender",
                    executable: "#{appdir}/Blender.app/Contents/MacOS/Blender"

    preflight_steps do
      set_permissions "*.app/**/__pycache__", "u+w", recursive: false
    end

    zap trash: [
      "~/Library/Application Support/Blender",
      "~/Library/Caches/Blender",
      "~/Library/Saved Application State/org.blenderfoundation.blender.savedState",
    ]
  end
  on_linux do
    version "5.3.0"
    sha256 "dacb8264197a3f7fda6001285a5a506fc97ee943881261c2c3bd63c882f22e05"

    url "https://download.blender.org/release/Blender#{version.major_minor}/blender-#{version}-linux-x64.tar.xz"

    livecheck do
      url "https://download.blender.org/release/"
      regex(/href=.*?blender[._-]v?(\d+(?:\.\d+)+)-linux-x64\.tar\.xz/i)
      strategy :page_match do |page, regex|
        major_minor_versions =
          page.scan(%r{href=["']?[^"' >]*?Blender[._-]?v?(\d+(?:\.\d+)+)/?["' >]}i)
              .flatten
              .uniq
              .sort_by { |v| Version.new(v) }
        next if major_minor_versions.blank?

        directory_page = Homebrew::Livecheck::Strategy.page_content(
          URI.join(@url, "Blender#{major_minor_versions.last}/").to_s,
        )[:content]
        next if directory_page.blank?

        directory_page.scan(regex).map { |match| match[0] }
      end
    end

    depends_on arch: :x86_64

    binary "blender-#{version}-linux-x64/blender"
    artifact "blender-#{version}-linux-x64/blender.desktop",
             target: "~/.local/share/applications/blender.desktop"
    artifact "blender-#{version}-linux-x64/blender.svg",
             target: "~/.local/share/icons/hicolor/scalable/apps/blender.svg"

    preflight_steps do
      inreplace "blender-{{version}}-linux-x64/blender.desktop", "Exec=blender",
                "Exec={{HOMEBREW_PREFIX}}/bin/blender"
    end

    zap trash: [
      "~/.cache/blender",
      "~/.config/blender",
    ]
  end

  name "Blender"
  desc "3D creation suite"
  homepage "https://www.blender.org/"

  conflicts_with cask: "blender@lts"
end
