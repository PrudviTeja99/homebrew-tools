#!/usr/bin/env python3
"""Discover macOS-only casks with Linux AppImages and generate tap casks."""

import argparse
import glob
import hashlib
import json
import os
import re
import subprocess
import sys
import urllib.error
import urllib.request

GH_REPO_RE = re.compile(r"https?://github\.com/([^/]+)/([^/]+)/releases/")
APPIMAGE_RE = re.compile(r"\.appimage$", re.I)
EXCLUDE_RE = re.compile(
    r"(\.sha256|\.sha512|\.sig|\.asc|\.blockmap|\.yml|\.yaml|\.zsync)",
    re.I,
)


def fetch_json(url: str, headers=None):
    hdrs = {"User-Agent": "homebrew-tools-discover/1.0"}
    if headers:
        hdrs.update(headers)
    req = urllib.request.Request(url, headers=hdrs)
    with urllib.request.urlopen(req, timeout=30) as r:
        return json.load(r)


def sha256_url(url: str) -> str:
    req = urllib.request.Request(url, headers={"User-Agent": "homebrew-tools-discover/1.0"})
    h = hashlib.sha256()
    with urllib.request.urlopen(req, timeout=180) as r:
        if r.status != 200:
            raise RuntimeError(f"HTTP {r.status}")
        while True:
            chunk = r.read(1024 * 1024)
            if not chunk:
                break
            h.update(chunk)
    return h.hexdigest()


def get_release_assets(owner: str, repo: str, gh_token: str | None):
    headers = {"Accept": "application/vnd.github+json"}
    if gh_token:
        headers["Authorization"] = f"Bearer {gh_token}"
    try:
        data = fetch_json(
            f"https://api.github.com/repos/{owner}/{repo}/releases/latest",
            headers=headers,
        )
        tag = data.get("tag_name") or ""
        assets = [
            (a["name"], a["browser_download_url"])
            for a in data.get("assets", [])
            if APPIMAGE_RE.search(a["name"]) and not EXCLUDE_RE.search(a["name"])
        ]
        return tag, assets
    except Exception:
        return None, []


def classify_appimages(assets):
    arm64 = None
    x64 = None
    noarch = None
    for name, url in assets:
        low = name.lower()
        if any(k in low for k in ("arm64", "aarch64")):
            arm64 = arm64 or (name, url)
        elif any(k in low for k in ("x86_64", "amd64", "x64")):
            x64 = x64 or (name, url)
        else:
            noarch = noarch or (name, url)
    if not x64 and noarch:
        x64 = noarch
    return arm64, x64


def has_linux_support(cask_json: dict) -> bool:
    vars_map = cask_json.get("variations") or {}
    for k, v in vars_map.items():
        if "linux" in k:
            dep = v.get("depends_on", cask_json.get("depends_on") or {})
            if not (isinstance(dep, dict) and "macos" in dep):
                return True
    return False


def ruby_quote(s: str) -> str:
    return json.dumps(s)


def generate_cask_rb(token: str, cask_json: dict, off_rb: str, x64_info: tuple, arm64_info: tuple | None) -> str | None:
    """Build a clean multi-OS cask .rb for simple version/url official casks."""
    m_ver = re.search(r'^\s*version\s+"([^"]+)"', off_rb, re.M)
    if not m_ver:
        return None
    version = m_ver.group(1)

    # Reject complex multi-OS/multi-version official casks we shouldn't auto-rewrite
    if re.search(r"^\s*on_(arm|intel|monterey|ventura|sonoma|sequoia|big_sur)\b", off_rb, re.M):
        return None
    if "on_system_conditional" in off_rb:
        return None

    m_url = re.search(r'^\s*url\s+(".*?")', off_rb, re.M)
    if not m_url:
        return None
    mac_url = m_url.group(1)

    # Extract macOS sha256 block
    mac_sha_arm = None
    mac_sha_intel = None
    mac_sha_single = None
    m_sha_pair = re.search(
        r'sha256\s+arm:\s+"([0-9a-f]+|:[a-z_]+)"\s*,\s*intel:\s+"([0-9a-f]+|:[a-z_]+)"',
        off_rb,
        re.S,
    )
    if m_sha_pair:
        mac_sha_arm, mac_sha_intel = m_sha_pair.group(1), m_sha_pair.group(2)
    else:
        m_sha_one = re.search(r'^\s*sha256\s+"([0-9a-f]+)"', off_rb, re.M)
        if m_sha_one:
            mac_sha_single = m_sha_one.group(1)
        else:
            return None

    # Extract macOS arch if present
    m_arch = re.search(r'^\s*arch\s+(.+)$', off_rb, re.M)
    mac_arch_line = m_arch.group(1).strip() if m_arch else None

    # Extract macOS depends_on
    mac_deps = re.findall(r'^\s*(depends_on\s+(?!:macos\b).+)$', off_rb, re.M)

    # Extract app / binary / uninstall / zap from official cask
    apps = re.findall(r'^\s*(app\s+.+)$', off_rb, re.M)
    if not apps:
        return None

    names = cask_json.get("name") or [token]
    desc = cask_json.get("desc") or ""
    homepage = cask_json.get("homepage") or ""
    auto_updates = "auto_updates true" in off_rb

    x64_name, x64_url, x64_sha = x64_info

    # Parameterize version in Linux URLs where possible
    v_first = version.split(",")[0]
    x64_url_tpl = x64_url.replace(v_first, "#{version}") if v_first in x64_url else x64_url

    lines = [f'cask "{token}" do']
    lines.append(f'  version "{version}"')
    if mac_sha_arm and mac_sha_intel:
        lines.append(f'  sha256 arm:          "{mac_sha_arm}",')
        lines.append(f'         intel:        "{mac_sha_intel}",')
    else:
        lines.append(f'  sha256 arm:          "{mac_sha_single}",')
        lines.append(f'         intel:        "{mac_sha_single}",')

    if arm64_info:
        arm_name, arm_url, arm_sha = arm64_info
        lines.append(f'         arm64_linux:  "{arm_sha}",')
        lines.append(f'         x86_64_linux: "{x64_sha}"')
    else:
        lines.append(f'         x86_64_linux: "{x64_sha}"')

    lines.append("")
    lines.append("  on_macos do")
    if mac_arch_line:
        lines.append(f"    arch {mac_arch_line}")
        lines.append("")
    lines.append(f"    url {mac_url}")
    for d in mac_deps:
        lines.append(f"    {d}")
    for a in apps:
        lines.append(f"    {a}")
    lines.append("    zap :not_required")
    lines.append("  end")
    lines.append("  on_linux do")
    if arm64_info:
        lines.append("    on_arm do")
        arm_url_tpl = arm64_info[1].replace(v_first, "#{version}") if v_first in arm64_info[1] else arm64_info[1]
        lines.append(f'      url "{arm_url_tpl}"')
        lines.append(f'      app_image "{arm64_info[0].replace(v_first, "#{version}")}", target: "{token}.AppImage"')
        lines.append("    end")
        lines.append("    on_intel do")
        lines.append(f'      url "{x64_url_tpl}"')
        lines.append(f'      app_image "{x64_name.replace(v_first, "#{version}")}", target: "{token}.AppImage"')
        lines.append("    end")
    else:
        lines.append(f'    url "{x64_url_tpl}"')
        lines.append("    depends_on arch: :x86_64")
        lines.append(f'    app_image "{x64_name.replace(v_first, "#{version}")}", target: "{token}.AppImage"')

    lines.append("")
    lines.append("    zap trash: [")
    lines.append(f'      "~/.cache/{token}",')
    lines.append(f'      "~/.config/{token}",')
    lines.append("    ]")
    lines.append("  end")
    lines.append("")
    for n in names:
        lines.append(f"  name {ruby_quote(n)}")
    if desc:
        lines.append(f"  desc {ruby_quote(desc)}")
    if homepage:
        lines.append(f"  homepage {ruby_quote(homepage)}")
    lines.append("")
    lines.append("  livecheck do")
    lines.append(f'    url "https://github.com/{GH_REPO_RE.match(cask_json["url"]).group(1)}/{GH_REPO_RE.match(cask_json["url"]).group(2)}"')
    lines.append("    strategy :github_latest")
    lines.append("  end")
    if auto_updates:
        lines.append("")
        lines.append("  auto_updates true")
    lines.append("end")
    return "\n".join(lines) + "\n"


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--max-prs", type=int, default=5)
    parser.add_argument("--casks", default="")
    parser.add_argument("--min-installs", type=int, default=0)
    parser.add_argument("--dry-run", action="store_true")
    args = parser.parse_args()

    tap_root = os.getcwd()
    tap_repo_dir = subprocess.check_output(["brew", "--repository", "PrudviTeja99/tools"], text=True).strip()
    is_same_tap = os.path.realpath(tap_root) == os.path.realpath(tap_repo_dir)
    existing = {os.path.basename(f)[:-3] for f in glob.glob(os.path.join(tap_root, "Casks", "*.rb"))}
    brew_cask_dir = subprocess.check_output(["brew", "--repository", "homebrew/cask"], text=True).strip()
    gh_token = os.environ.get("GH_TOKEN") or os.environ.get("GITHUB_TOKEN")

    open_prs = set()
    try:
        prs_raw = subprocess.check_output(
            ["gh", "pr", "list", "--state", "open", "--limit", "200", "--json", "headRefName"],
            text=True,
        )
        for pr in json.loads(prs_raw):
            ref = pr.get("headRefName", "")
            if ref.startswith("add-"):
                open_prs.add(ref[4:])
    except Exception:
        pass

    jws = fetch_json("https://formulae.brew.sh/api/cask.jws.json")
    casks = json.loads(jws["payload"])
    analytics = fetch_json("https://formulae.brew.sh/api/analytics/cask-install/30d.json")
    installs = {
        i["cask"]: int(str(i.get("count", "0")).replace(",", "") or 0)
        for i in analytics.get("items", [])
        if i.get("cask")
    }

    requested = set(args.casks.split()) if args.casks.strip() else None
    pool = []
    for c in casks:
        tok = c["token"]
        if requested is not None and tok not in requested:
            continue
        if requested is None and ("@" in tok or tok.startswith("font-")):
            continue
        if c.get("deprecated") or c.get("disabled"):
            continue
        if tok in existing or tok in open_prs or has_linux_support(c):
            continue
        cnt = installs.get(tok, 0)
        if cnt < args.min_installs:
            continue
        if GH_REPO_RE.match(c.get("url") or ""):
            pool.append((cnt, c))

    pool.sort(key=lambda x: (-x[0], x[1]["token"]))
    print(f"Scanning {len(pool)} GitHub-hosted macOS-only candidates (max PRs: {args.max_prs})...")

    created = 0
    for cnt, c in pool:
        if created >= args.max_prs:
            break
        tok = c["token"]
        m = GH_REPO_RE.match(c["url"])
        owner, repo = m.group(1), m.group(2)
        tag, assets = get_release_assets(owner, repo, gh_token)
        if not assets:
            continue

        arm64, x64 = classify_appimages(assets)
        if not x64:
            continue

        off_path = os.path.join(brew_cask_dir, "Casks", tok[0], f"{tok}.rb")
        if not os.path.exists(off_path):
            continue
        off_rb = open(off_path).read()
        m_ver = re.search(r'^\s*version\s+"([^"]+)"', off_rb, re.M)
        if not m_ver:
            continue
        off_ver = m_ver.group(1).split(",")[0]
        tag_ver = tag.lstrip("v")

        def adapt(url):
            if off_ver == tag_ver:
                return url
            return url.replace(tag, f"v{off_ver}" if tag.startswith("v") else off_ver).replace(tag_ver, off_ver)

        x64_url = adapt(x64[1])
        try:
            x64_sha = sha256_url(x64_url)
        except Exception as e:
            print(f"Skip {tok}: x64 download failed ({e})")
            continue

        arm64_info = None
        if arm64:
            arm_url = adapt(arm64[1])
            try:
                arm_sha = sha256_url(arm_url)
                arm64_info = (arm64[0], arm_url, arm_sha)
            except Exception:
                pass

        content = generate_cask_rb(tok, c, off_rb, (x64[0], x64_url, x64_sha), arm64_info)
        if not content:
            print(f"Skip {tok}: complex official cask structure")
            continue

        target = os.path.join(tap_root, "Casks", f"{tok}.rb")
        with open(target, "w") as f:
            f.write(content)
        tap_target = os.path.join(tap_repo_dir, "Casks", f"{tok}.rb")
        if not is_same_tap:
            with open(tap_target, "w") as f:
                f.write(content)

        style_rc = subprocess.call(["brew", "style", "--fix", target])
        if not is_same_tap:
            with open(tap_target, "w") as f:
                f.write(open(target).read())
        audit_rc = subprocess.call([
            "brew", "audit", "--cask", "--strict", "--os=all", "--arch=all",
            f"PrudviTeja99/tools/{tok}",
        ])
        if style_rc != 0 or audit_rc != 0:
            print(f"Skip {tok}: failed style/audit")
            os.remove(target)
            if not is_same_tap and os.path.exists(tap_target):
                os.remove(tap_target)
            continue

        if args.dry_run:
            print(f"[DRY-RUN] Validated {tok} ({cnt} installs/30d)")
            os.remove(target)
            if not is_same_tap and os.path.exists(tap_target):
                os.remove(tap_target)
            created += 1
            continue

        branch = f"add-{tok}"
        subprocess.check_call(["git", "checkout", "-B", branch, "origin/main"])
        subprocess.check_call(["git", "add", f"Casks/{tok}.rb"])
        subprocess.check_call(["git", "commit", "-m", f"{tok}: add cask with Linux AppImage support"])
        subprocess.check_call(["git", "push", "--force-with-lease", "origin", branch])
        body = (
            f"Automatically discovered Linux AppImage support for `{tok}` ({cnt:,} installs / 30d).\n\n"
            f"- **Upstream:** https://github.com/{owner}/{repo}\n"
            f"- **Version:** `{m_ver.group(1)}`\n"
            f"- **x86_64 AppImage:** `{x64[0]}` (`{x64_sha}`)\n"
        )
        if arm64_info:
            body += f"- **arm64 AppImage:** `{arm64_info[0]}` (`{arm64_info[2]}`)\n"
        subprocess.check_call([
            "gh", "pr", "create",
            "--base", "main",
            "--head", branch,
            "--title", f"{tok}: add Linux AppImage support",
            "--body", body,
        ])
        subprocess.check_call(["git", "checkout", "main"])
        created += 1
        print(f"Opened PR for {tok} ({created}/{args.max_prs})")

    print(f"Finished. Processed {created} cask(s).")


if __name__ == "__main__":
    main()
