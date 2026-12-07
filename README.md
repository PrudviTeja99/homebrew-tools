# homebrew-tools

Personal Homebrew tap providing cross-platform macOS and Linux casks, with first-class support for Linux desktop applications alongside macOS builds.

## Usage

```bash
# Add the tap
brew tap PrudviTeja99/tools

# Browse available casks in this tap
brew search prudviteja99/tools/

# Install a cask (example)
brew install --cask PrudviTeja99/tools/intellij-idea

# Upgrade or completely remove a cask and its tracked state
brew upgrade --cask PrudviTeja99/tools/intellij-idea
brew uninstall --cask --zap PrudviTeja99/tools/intellij-idea
```

## Linux Cask Support

Casks in this tap support both macOS (`on_macos`) and Linux (`on_linux`), as well as Linux-only tools (`depends_on :linux`), using:

- `app_image` stanzas for upstream Linux `.AppImage` releases
- `binary` links and `artifact` icon installation into `~/.local/share/icons/hicolor/` (using bundled fallback assets in [`icons/`](icons) when needed)
- `postflight_steps` and `uninstall_postflight_steps` to manage XDG desktop entries under `~/.local/share/applications/`
- Linux `zap trash:` paths covering `~/.config/`, `~/.cache/`, `~/.local/share/`, and app dot-directories

## Repository Layout

- [`Casks/`](Casks) — Homebrew cask definitions for macOS and Linux
- [`icons/`](icons) — Bundled application icons used by Linux casks whose upstream archives do not ship standalone icon files
- [`.github/workflows/`](.github/workflows) — CI validation, version bumping, and cask maintenance automation

## Automation & CI

| Workflow | Trigger | Purpose |
| --- | --- | --- |
| [`tests.yml`](.github/workflows/tests.yml) | Push to `main`, PRs | Runs `brew style` (autofixing on tap PRs) and `brew audit --cask --strict --os=all --arch=all` on `ubuntu-latest`. |
| [`autobump.yml`](.github/workflows/autobump.yml) | Twice daily (`37 1,13 * * *` UTC), manual | Checks livecheck versions and opens `bump-*` PRs for outdated casks. |
| [`automerge_bump.yml`](.github/workflows/automerge_bump.yml) | After `Tests` succeeds | Squash-merges open `bump-*` PRs created within the repository. |
| [`cleanup-bump-branches.yml`](.github/workflows/cleanup-bump-branches.yml) | Closed PRs | Deletes closed `bump-*` branches. |
| [`discover-casks.yml`](.github/workflows/discover-casks.yml) | Weekly Sunday (`17 3 * * 0` UTC), manual | Discovers candidate Linux casks and opens PRs. |
| [`discover_zap.yml`](.github/workflows/discover_zap.yml) | Manual (`workflow_dispatch`) | Launches one, several, or all casks briefly on Linux to discover new `zap trash:` paths. |

## Local Validation

Before opening a pull request, validate modified casks locally:

```bash
brew style PrudviTeja99/tools
brew audit --cask --strict --os=all --arch=all PrudviTeja99/tools/<cask>
```
