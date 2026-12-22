# homebrew-tools — Homebrew Casks for Linux

Unofficial [Homebrew](https://brew.sh/) tap providing **Linux cask support** for desktop applications that are **not yet added to or not supported on Linux in the official `Homebrew/homebrew-cask` repository**, alongside cross-platform macOS builds and selected Linux-only apps.

If you use Homebrew on Linux (Linuxbrew) and run into macOS-only casks or missing GUI apps, this tap lets you install, upgrade, and cleanly uninstall upstream `.AppImage` and native Linux releases with `brew install --cask`.

## Why This Tap?

- **Fills upstream Linux cask gaps:** Adds Linux support (`on_linux`) for popular desktop apps that are still macOS-only or unavailable in official `homebrew/cask`, plus Linux-only utilities (`depends_on :linux`).
- **Native AppImage & archive support:** Packages upstream Linux `.AppImage` releases (via `app_image`), tarballs, zip archives, and standalone binaries for `x86_64` and `ARM64` (`aarch64`) where upstream publishes them.
- **Proper Linux desktop integration:** Configures CLI `binary` links, hicolor icons, and XDG `.desktop` launchers under `~/.local/share/applications/`, plus thorough `zap trash:` paths for clean removals.
- **Continuously updated & audited:** Automated workflows check livecheck versions twice daily, discover macOS-only upstream casks that ship Linux AppImages every week, and run strict `brew style` and `brew audit` checks across all OSes and architectures.

> **Note:** This is an independent community tap, not affiliated with the Homebrew project or upstream application vendors. All casks download directly from official upstream release URLs and are verified with SHA-256 checksums wherever upstream provides pinned releases.

## Quick Start

```bash
# Add the tap
brew tap PrudviTeja99/tools

# Browse all available casks in this tap
brew search prudviteja99/tools/

# Install a cask from this tap (use the full prefix to prefer this tap over homebrew/cask)
brew install --cask PrudviTeja99/tools/intellij-idea

# Upgrade an installed cask
brew upgrade --cask PrudviTeja99/tools/intellij-idea

# Completely uninstall a cask and remove tracked config, cache, and state files
brew uninstall --cask --zap PrudviTeja99/tools/intellij-idea
```

> **Tip:** Always include the `PrudviTeja99/tools/` prefix when installing a cask that also exists in official `homebrew/cask` (for example, `PrudviTeja99/tools/1password` or `PrudviTeja99/tools/visual-studio-code`) so Homebrew resolves the Linux-enabled definition from this tap instead of an upstream macOS-only cask.

## Included Apps (Highlights)

Browse the full, always-up-to-date catalog in [`Casks/`](Casks) or run `brew search prudviteja99/tools/`. Notable casks include:

- **IDEs, Editors & Developer Tools:** `visual-studio-code`, `cursor`, `windsurf`, `zed`, `intellij-idea`, `pycharm`, `goland`, `webstorm`, `clion`, `rider`, `rustrover`, `phpstorm`, `rubymine`, `datagrip`, `android-studio`, `sublime-text`, `sublime-merge`, `dbeaver-community`, `postman`, `podman-desktop`, `wezterm`, `lapce`, `lite-xl`, `neovide-app`, `eclipse-java`
- **Browsers & Communication:** `firefox`, `brave-browser`, `floorp`, `tor-browser`, `thunderbird`, `discord`, `telegram-desktop`, `session`, `equibop`
- **Security, Notes & Productivity:** `1password`, `veracrypt`, `ente-auth`, `trilium-notes`, `siyuan`, `simplenote`, `acreom`, `calibre`, `jabref`, `wordpresscom`
- **Creative, 3D, Media & Gaming:** `blender`, `lmms`, `gyroflow`, `orcaslicer`, `lutris`, `protonup-qt`, `modrinth`, `r2modman`, `retroarch`, `pcsx2`, `rpcs3`, `cemu`, `duckstation`, `ppsspp-app`, `sunshine`, `spotube`, `supersonic`

## Linux Cask Implementation Details

Casks in this tap support both macOS (`on_macos`) and Linux (`on_linux`), as well as Linux-only tools (`depends_on :linux`), using:

- `app_image` stanzas for upstream Linux `.AppImage` releases
- `binary` links and `artifact` icon installation into `~/.local/share/icons/hicolor/` (using bundled fallback assets in [`icons/`](icons) when upstream archives do not ship standalone icons)
- `postflight_steps` and `uninstall_postflight_steps` to manage XDG desktop entries under `~/.local/share/applications/`
- Linux `zap trash:` paths covering `~/.config/`, `~/.cache/`, `~/.local/share/`, and app dot-directories

## Frequently Asked Questions

### Does this tap replace the official `Homebrew/homebrew-cask`?

No. Keep using official `homebrew/cask` for packages it already supports on Linux. Use `PrudviTeja99/tools/<cask>` specifically for apps that do not yet have Linux support upstream or are not available in official Homebrew.

### How does this tap handle Linux AppImage apps?

Casks that distribute `.AppImage` binaries use Homebrew's `app_image` stanza along with icon and `.desktop` launcher integration where applicable, so apps behave like native desktop installations and can be updated or removed with standard `brew` commands.

### What Linux architectures are supported?

Support depends on what each upstream project publishes. Both `x86_64` (Intel/AMD 64-bit) and `ARM64` (`aarch64`) builds are included whenever upstream provides them; casks without an ARM64 Linux release are scoped to `x86_64`.

## Repository Layout

- [`Casks/`](Casks) — Homebrew cask definitions with Linux and cross-platform macOS support
- [`icons/`](icons) — Bundled application icons used by Linux casks whose upstream archives do not ship standalone icon files
- [`.github/scripts/`](.github/scripts) — Automation scripts (including [`discover_linux_casks.py`](.github/scripts/discover_linux_casks.py))
- [`.github/workflows/`](.github/workflows) — CI validation, version bumping, and cask maintenance automation

## Automation & CI

| Workflow | Trigger | Purpose |
| --- | --- | --- |
| [`tests.yml`](.github/workflows/tests.yml) | Push to `main`, PRs | Runs `brew style` (autofixing on tap PRs) and `brew audit --cask --strict --os=all --arch=all` on `ubuntu-latest`. |
| [`autobump.yml`](.github/workflows/autobump.yml) | Twice daily (`37 1,13 * * *` UTC), manual | Checks livecheck versions and opens `bump-*` PRs for outdated casks. |
| [`automerge_bump.yml`](.github/workflows/automerge_bump.yml) | After `Tests` succeeds | Squash-merges open `bump-*` PRs created within the repository. |
| [`cleanup-bump-branches.yml`](.github/workflows/cleanup-bump-branches.yml) | Closed PRs | Deletes closed `bump-*` branches. |
| [`discover-casks.yml`](.github/workflows/discover-casks.yml) | Weekly Sunday (`17 3 * * 0` UTC), manual | Discovers candidate macOS-only casks with upstream Linux AppImages and opens PRs. |
| [`discover_zap.yml`](.github/workflows/discover_zap.yml) | Manual (`workflow_dispatch`) | Launches one, several, or all casks briefly on Linux to discover new `zap trash:` paths. |

## Contributing & Requesting Casks

Want Linux support for a cask that is still missing or macOS-only upstream?

- **Open an issue** with the app name, official homepage, and upstream Linux download URL (`.AppImage`, tarball, or archive).
- **Submit a pull request** adding or updating a file in [`Casks/`](Casks), and validate locally before pushing:

```bash
brew style PrudviTeja99/tools
brew audit --cask --strict --os=all --arch=all PrudviTeja99/tools/<cask>
```
