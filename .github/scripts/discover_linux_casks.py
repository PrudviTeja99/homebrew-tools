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


def extract_top_level_stanzas(off_rb: str) -> list[str]:
    """Split the body inside `cask ... do ... end` into complete stanza blocks."""
    lines = off_rb.splitlines()
    # Find opening `cask "..." do` and matching closing `end`
    start_idx = None
    for i, line in enumerate(lines):
        if re.match(r'^\s*cask\s+"[^"]+"\s+do\s*$', line):
            start_idx = i + 1
            break
    if start_idx is None:
        return []
    end_idx = len(lines) - 1
    while end_idx > start_idx and lines[end_idx].strip() != "end":
        end_idx -= 1

    stanzas = []
    buf = []
    do_depth = 0
    bracket_depth = 0
    paren_depth = 0
    in_heredoc = None

    for raw in lines[start_idx:end_idx]:
        stripped = raw.strip()
        if not buf and (not stripped or stripped.startswith("#")):
            continue

        buf.append(raw)
        if in_heredoc:
            if stripped == in_heredoc:
                in_heredoc = None
            continue

        m_hd = re.search(r"<<[-~]?['\"]?([A-Za-z_][A-Za-z0-9_]*)['\"]?", raw)
        if m_hd:
            in_heredoc = m_hd.group(1)

        code = re.sub(r'#.*$', '', raw) if '"' not in raw and "'" not in raw else raw
        if re.search(r'\bdo\b(?:\s*\|[^|]*\|)?\s*$', code):
            do_depth += 1
        elif re.match(r'^\s*end\s*$', code) and do_depth > 0:
            do_depth -= 1

        bracket_depth += raw.count("[") - raw.count("]")
        paren_depth += raw.count("(") - raw.count(")")
        cont = stripped.endswith(",") or stripped.endswith("\\")

        if do_depth == 0 and bracket_depth <= 0 and paren_depth <= 0 and not cont and not in_heredoc:
            stanzas.append("\n".join(buf))
            buf = []
            bracket_depth = 0
            paren_depth = 0

    if buf:
        stanzas.append("\n".join(buf))
    return stanzas


def reindent_block(block: str, target_indent: int) -> str:
    raw_lines = block.splitlines()
    first_indent = len(raw_lines[0]) - len(raw_lines[0].lstrip())
    out = []
    for line in raw_lines:
        if not line.strip():
            out.append("")
            continue
        cur_indent = len(line) - len(line.lstrip())
        rel = max(0, cur_indent - first_indent)
        out.append((" " * (target_indent + rel)) + line.lstrip())
    return "\n".join(out)


def generate_cask_rb(token: str, cask_json: dict, off_rb: str, x64_info: tuple, arm64_info: tuple | None) -> str | None:
    """Build a clean multi-OS cask .rb preserving official macOS stanzas."""
    m_ver = re.search(r'^\s*version\s+"([^"]+)"', off_rb, re.M)
    if not m_ver:
        return None
    version = m_ver.group(1)
    if "," in version:
        return None

    # Reject complex multi-OS/multi-version official casks we shouldn't auto-rewrite
    if re.search(r"^\s*on_(arm|intel|monterey|ventura|sonoma|sequoia|big_sur)\b", off_rb, re.M):
        return None
    if "on_system_conditional" in off_rb:
        return None

    m = GH_REPO_RE.match(cask_json.get("url") or "")
    if not m:
        return None
    owner, repo = m.group(1), m.group(2)

    stanzas = extract_top_level_stanzas(off_rb)
    if not stanzas:
        return None

    mac_arch_block = None
    mac_local_vars = []
    mac_url_block = None
    mac_depends = []
    mac_artifacts = []
    mac_uninstall = []
    mac_zap = []
    mac_livecheck = None
    top_conflicts = []
    auto_updates = False
    mac_sha_arm = None
    mac_sha_intel = None
    mac_sha_single = None

    for st in stanzas:
        head = st.lstrip()
        if head.startswith("arch "):
            mac_arch_block = st
        elif re.match(r"^[a-z_][a-z0-9_]*\s*=", head):
            mac_local_vars.append(st)
        elif head.startswith("url "):
            mac_url_block = st
        elif head.startswith("sha256 "):
            m_pair = re.search(
                r'sha256\s+arm:\s+"([0-9a-f]+|:[a-z_]+)"\s*,\s*intel:\s+"([0-9a-f]+|:[a-z_]+)"',
                st,
                re.S,
            )
            if m_pair:
                mac_sha_arm, mac_sha_intel = m_pair.group(1), m_pair.group(2)
            else:
                m_one = re.search(r'sha256\s+"([0-9a-f]+)"', st)
                if m_one:
                    mac_sha_single = m_one.group(1)
                else:
                    return None
        elif head.startswith("depends_on "):
            if head.strip() != "depends_on :macos":
                mac_depends.append(st)
        elif head.startswith(("app ", "binary ", "command_wrapper ", "preflight_steps ", "postflight_steps ", "uninstall_postflight_steps ")):
            mac_artifacts.append(st)
        elif head.startswith("uninstall "):
            mac_uninstall.append(st)
        elif head.startswith("zap "):
            mac_zap.append(st)
        elif head.startswith("livecheck "):
            mac_livecheck = st
        elif head.startswith("conflicts_with "):
            top_conflicts.append(st)
        elif head.strip() == "auto_updates true":
            auto_updates = True
        elif head.startswith(("version ", "name ", "desc ", "homepage ")):
            continue
        else:
            # Unknown top-level stanza (e.g. pkg, suite, caveats, no_autobump!, deprecate!, etc.)
            return None

    if not mac_url_block or not mac_artifacts or not (mac_sha_single or (mac_sha_arm and mac_sha_intel)):
        return None
    if mac_livecheck and re.search(r'\bcask\s+"', mac_livecheck):
        return None

    # Determine whether livecheck can be shared or should be split per OS
    is_plain_github_livecheck = bool(
        mac_livecheck
        and "url :url" in mac_livecheck
        and "strategy :github_latest" in mac_livecheck
        and "regex" not in mac_livecheck
        and "do |" not in mac_livecheck
    )

    names = cask_json.get("name") or [token]
    desc = cask_json.get("desc") or ""
    homepage = cask_json.get("homepage") or ""

    x64_name, x64_url, x64_sha = x64_info
    x64_url_tpl = x64_url.replace(version, "#{version}") if version in x64_url else x64_url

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
    if mac_arch_block:
        lines.append(reindent_block(mac_arch_block, 4))
        lines.append("")
    for lv in mac_local_vars:
        lines.append(reindent_block(lv, 4))
    lines.append(reindent_block(mac_url_block, 4))
    if mac_livecheck and not is_plain_github_livecheck:
        lines.append("")
        lines.append(reindent_block(mac_livecheck, 4))
    for d in mac_depends:
        lines.append(reindent_block(d, 4))
    for a in mac_artifacts:
        lines.append(reindent_block(a, 4))
    for u in mac_uninstall:
        lines.append(reindent_block(u, 4))
    if mac_zap:
        for z in mac_zap:
            lines.append(reindent_block(z, 4))
    else:
        lines.append("    zap :not_required")
    lines.append("  end")
    lines.append("  on_linux do")
    if arm64_info:
        lines.append("    on_arm do")
        arm_url_tpl = arm64_info[1].replace(version, "#{version}") if version in arm64_info[1] else arm64_info[1]
        lines.append(f'      url "{arm_url_tpl}"')
        lines.append(f'      app_image "{arm64_info[0].replace(version, "#{version}")}", target: "{token}.AppImage"')
        lines.append("    end")
        lines.append("    on_intel do")
        lines.append(f'      url "{x64_url_tpl}"')
        lines.append(f'      app_image "{x64_name.replace(version, "#{version}")}", target: "{token}.AppImage"')
        lines.append("    end")
    else:
        lines.append(f'    url "{x64_url_tpl}"')
        lines.append("    depends_on arch: :x86_64")
        lines.append(f'    app_image "{x64_name.replace(version, "#{version}")}", target: "{token}.AppImage"')

    if not is_plain_github_livecheck:
        lines.append("")
        lines.append("    livecheck do")
        lines.append(f'      url "https://github.com/{owner}/{repo}"')
        lines.append("      strategy :github_latest")
        lines.append("    end")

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
    if is_plain_github_livecheck:
        lines.append("")
        lines.append("  livecheck do")
        lines.append(f'    url "https://github.com/{owner}/{repo}"')
        lines.append("    strategy :github_latest")
        lines.append("  end")
    if auto_updates or top_conflicts:
        lines.append("")
    if auto_updates:
        lines.append("  auto_updates true")
    for cf in top_conflicts:
        lines.append(reindent_block(cf, 2))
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

    seen_prs = set()
    try:
        prs_raw = subprocess.check_output(
            ["gh", "pr", "list", "--state", "all", "--limit", "500", "--json", "headRefName"],
            text=True,
        )
        for pr in json.loads(prs_raw):
            ref = pr.get("headRefName", "")
            if ref.startswith("add-"):
                seen_prs.add(ref[4:])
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
        if requested is None and ("@" in tok or tok.startswith("font-") or tok in seen_prs):
            continue
        if c.get("deprecated") or c.get("disabled"):
            continue
        if tok in existing or has_linux_support(c):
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
