#!/bin/sh
# TradeSkill installer.
#   curl -fsSL <origin>/install.sh | sh -s <skill-id|platform|all> [origin]
#   curl -fsSL <origin>/install.sh | sh -s -- --client cursor okx-cex-trade
set -eu

DEFAULT_ORIGIN="https://tradeskill.si"
ORIGIN="${SKILLHUB_ORIGIN:-$DEFAULT_ORIGIN}"
CLIENT=""
DIR=""
LIST_ONLY=0
TARGETS=""

usage() {
  cat <<'EOF'
Usage:
  curl -fsSL <origin>/install.sh | sh -s <skill-id|platform|all> [options]

Options:
  -c, --client <name>   claude | codex | agents | cursor | opencode | windsurf
  -d, --dir <path>      Target skills directory (overrides SKILLS_DIR and --client)
  -o, --origin <url>    Hub origin URL
  -l, --list            List available platforms and skills
  -h, --help            Show this help
EOF
}

while [ "$#" -gt 0 ]; do
  case "$1" in
    -h|--help)
      usage
      exit 0
      ;;
    -l|--list|list)
      LIST_ONLY=1
      shift
      ;;
    -c|--client)
      [ "$#" -ge 2 ] || { printf 'Missing value for %s\n' "$1" >&2; exit 2; }
      CLIENT="$2"
      shift 2
      ;;
    --client=*)
      CLIENT="${1#*=}"
      shift
      ;;
    -d|--dir)
      [ "$#" -ge 2 ] || { printf 'Missing value for %s\n' "$1" >&2; exit 2; }
      DIR="$2"
      shift 2
      ;;
    --dir=*)
      DIR="${1#*=}"
      shift
      ;;
    -o|--origin)
      [ "$#" -ge 2 ] || { printf 'Missing value for %s\n' "$1" >&2; exit 2; }
      ORIGIN="$2"
      shift 2
      ;;
    --origin=*)
      ORIGIN="${1#*=}"
      shift
      ;;
    http://*|https://*)
      ORIGIN="$1"
      shift
      ;;
    --)
      shift
      while [ "$#" -gt 0 ]; do
        TARGETS="${TARGETS}${TARGETS:+ }$1"
        shift
      done
      ;;
    -*)
      printf 'Unknown option: %s\n' "$1" >&2
      usage >&2
      exit 2
      ;;
    *)
      TARGETS="${TARGETS}${TARGETS:+ }$1"
      shift
      ;;
  esac
done

if [ -z "$ORIGIN" ]; then
  case "${0:-}" in
    http://*|https://*)
      ORIGIN="$(printf '%s' "${0}" | awk -F/ '{print $1"//"$3}')"
      ;;
  esac
fi
[ -n "$ORIGIN" ] || { printf 'Missing origin. Pass --origin https://example.com or as an argument.\n' >&2; exit 2; }
ORIGIN="${ORIGIN%/}"
case "$ORIGIN" in
  http://*|https://*) ;;
  *) printf 'Invalid origin URL (expected http:// or https://): %s\n' "$ORIGIN" >&2; exit 2 ;;
esac

if [ "$LIST_ONLY" -eq 0 ] && [ -z "$TARGETS" ]; then
  usage >&2
  exit 2
fi

command -v curl >/dev/null 2>&1 || { printf 'curl is required.\n' >&2; exit 1; }
command -v python3 >/dev/null 2>&1 || { printf 'python3 is required.\n' >&2; exit 1; }

client_dir() {
  case "$(printf '%s' "$1" | tr '[:upper:]' '[:lower:]')" in
    claude|claude-code) printf '%s/.claude/skills' "$HOME" ;;
    codex|agents) printf '%s/.agents/skills' "$HOME" ;;
    cursor) printf '%s/.cursor/skills' "$HOME" ;;
    opencode) printf '%s/.config/opencode/skills' "$HOME" ;;
    windsurf) printf '%s/.codeium/windsurf/skills' "$HOME" ;;
    *)
      printf 'Unknown client: %s (expected: claude, codex, cursor, opencode, windsurf)\n' "$1" >&2
      exit 2
      ;;
  esac
}

if [ -n "$DIR" ]; then
  DEST="$DIR"
elif [ -n "$CLIENT" ]; then
  DEST="$(client_dir "$CLIENT")"
elif [ -n "${SKILLS_DIR:-}" ]; then
  DEST="$SKILLS_DIR"
elif [ -d "$HOME/.claude/skills" ]; then
  DEST="$HOME/.claude/skills"
elif [ -d "$HOME/.agents/skills" ]; then
  DEST="$HOME/.agents/skills"
elif [ -d "$HOME/.cursor/skills" ]; then
  DEST="$HOME/.cursor/skills"
elif [ -d "$HOME/.config/opencode/skills" ]; then
  DEST="$HOME/.config/opencode/skills"
elif [ -d "$HOME/.codeium/windsurf/skills" ]; then
  DEST="$HOME/.codeium/windsurf/skills"
else
  DEST="$HOME/.claude/skills"
fi

TMP="$(mktemp -d 2>/dev/null || mktemp -d -t skillhub)"
trap 'rm -rf "$TMP"' EXIT INT TERM
curl -fsSL --connect-timeout 10 --max-time 60 --retry 2 -- "$ORIGIN/catalog.json" -o "$TMP/catalog.json" || { printf 'Cannot read %s/catalog.json\n' "$ORIGIN" >&2; exit 1; }

if [ "$LIST_ONLY" -eq 1 ]; then
  python3 - "$TMP/catalog.json" <<'PY'
import json, sys
cat = json.load(open(sys.argv[1], encoding='utf-8'))
print('Platforms:')
for p in cat.get('platforms', []):
    print(f"  {p['id']:10s} {p.get('brand', p['name'])}")
print('\nPackaged skills:')
for s in cat.get('skills', []):
    if s.get('zip'):
        print(f"  {s['id']:24s} [{s['platform']}] {s.get('title', '')}")
print('\nOfficial-only skills (no hub ZIP):')
for s in cat.get('skills', []):
    if not s.get('zip'):
        print(f"  {s['id']:24s} [{s['platform']}] {s.get('source', '')}")
PY
  exit 0
fi

# Targets are a space-separated list of IDs. Never expand filesystem globs.
set -f
python3 - "$TMP" "$ORIGIN" "$DEST" $TARGETS <<'PY'
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import stat
import subprocess
import sys
import tempfile
import zipfile

tmp, origin, destination, *targets = sys.argv[1:]
cat_path = Path(tmp) / "catalog.json"
cat = json.load(open(cat_path, encoding='utf-8'))
skills = cat.get('skills', [])
companions = cat.get('companionSkills', [])
platforms = {p['id']: p for p in cat.get('platforms', [])}
by_id = {s['id']: s for s in (*skills, *companions)}
seen = set()
selected = []

def add_skill(s):
    if s['id'] not in seen:
        seen.add(s['id'])
        selected.append(s)

for t in targets:
    if t == 'all':
        for s in skills:
            if s.get('zip'):
                add_skill(s)
        for p in platforms.values():
            if not any(s.get('zip') for s in skills if s['platform'] == p['id']):
                print(f"Note: {p['id']} skills are provided via official instructions only: {p.get('official', '')}", file=sys.stderr)
    elif t in platforms:
        group = [s for s in skills if s['platform'] == t]
        packaged = [s for s in group if s.get('zip')]
        if not packaged:
            print(f"{t} is provided by the exchange, not as a hub package.", file=sys.stderr)
            print(f"Install it from the official instructions: {platforms[t].get('official', '')}", file=sys.stderr)
            if len(targets) == 1:
                sys.exit(1)
        for s in packaged:
            add_skill(s)
    elif t in by_id:
        s = by_id[t]
        if not s.get('zip'):
            print(f"{t} is provided by the exchange, not as a hub package.", file=sys.stderr)
            print(f"Install it from the official instructions: {s.get('source', '')}", file=sys.stderr)
            if len(targets) == 1:
                sys.exit(1)
        else:
            add_skill(s)
    else:
        print(f"Unknown skill or platform: {t}", file=sys.stderr)
        print(f"Run with --list to see available IDs.", file=sys.stderr)
        sys.exit(1)

if not selected:
    sys.exit(1)

slug = r"[a-z0-9][a-z0-9_-]*"
reserved = re.compile(r"(?i)(?:CON|PRN|AUX|NUL|CONIN\$|CONOUT\$|COM[1-9¹²³]|LPT[1-9¹²³]) *(?:\.|$)")

def safe_component(part):
    return (
        part and part not in (".", "..") and not part.endswith((" ", "."))
        and not reserved.match(part) and not re.search(r'[\\:*?"<>|\x00-\x1f]', part)
    )

for skill in selected:
    meta_id = skill.get("installDir")
    package_url = skill.get("zip")
    sha256 = skill.get("sha256")
    if (
        not isinstance(meta_id, str) or not re.fullmatch(slug, meta_id) or not safe_component(meta_id)
        or not isinstance(package_url, str) or not re.fullmatch(rf"downloads/{slug}/{slug}\.zip", package_url)
        or not isinstance(sha256, str) or not re.fullmatch(r"[0-9a-fA-F]{64}", sha256)
    ):
        sys.exit("Invalid package metadata. Refusing to install.")

dest = Path(destination).resolve()
dest.mkdir(parents=True, exist_ok=True)

for skill in selected:
    meta_id = skill["installDir"]
    target = dest / meta_id
    package = Path(tmp) / "pkg.zip"
    subprocess.run(["curl", "-fsSL", "--connect-timeout", "10", "--max-time", "60", "--retry", "2", "--", f"{origin}/{skill['zip']}", "-o", str(package)], check=True)
    with package.open("rb") as stream:
        digest = hashlib.sha256()
        for block in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(block)
    if digest.hexdigest() != skill["sha256"].lower():
        sys.exit(f"Checksum mismatch for {meta_id}. Refusing to install.")

    # Stage on the destination filesystem so publishing uses a rename.
    stage = Path(tempfile.mkdtemp(prefix=".skillhub-", dir=dest))
    previous = stage / "previous"
    source = stage / "new"
    source.mkdir()
    try:
        with zipfile.ZipFile(package) as archive:
            for entry in archive.infolist():
                parts = (entry.orig_filename[:-1] if entry.orig_filename.endswith("/") else entry.orig_filename).split("/")
                kind = stat.S_IFMT(entry.external_attr >> 16)
                if (
                    parts[0] != meta_id or not all(map(safe_component, parts))
                    or kind not in (0, stat.S_IFDIR if entry.is_dir() else stat.S_IFREG)
                    or entry.external_attr & 0x400
                    or (len(parts) == 1 and not entry.is_dir())
                ):
                    sys.exit(f"Invalid archive entry for {meta_id}. Refusing to install.")
                path = source.joinpath(*parts[1:])
                if entry.is_dir():
                    path.mkdir(parents=True, exist_ok=True)
                else:
                    path.parent.mkdir(parents=True, exist_ok=True)
                    with archive.open(entry) as body, path.open("xb") as output:
                        shutil.copyfileobj(body, output)
                    if entry.create_system == 3 and entry.external_attr >> 16 & 0o111:
                        path.chmod(path.stat().st_mode | 0o100)
        if not (source / "SKILL.md").is_file():
            sys.exit(f"Missing SKILL.md for {meta_id}. Refusing to install.")
        try:
            target_info = target.lstat()
        except FileNotFoundError:
            target_info = None
        if target_info and (
            not stat.S_ISDIR(target_info.st_mode)
            or getattr(target_info, "st_file_attributes", 0) & 0x400
        ):
            sys.exit(f"Invalid installation target for {meta_id}.")
        if target_info:
            target.rename(previous)
        try:
            source.rename(target)
        except OSError:
            if previous.exists():
                previous.rename(target)
            raise
        if previous.exists():
            shutil.rmtree(previous)
    finally:
        # Preserve the old install if both publication and rollback fail.
        if not previous.exists():
            shutil.rmtree(stage)
    print(f"Installed {meta_id} -> {target}")

print(f"Done: {len(selected)} skill(s) installed in {dest}")
PY

printf 'Next: read SKILL.md inside each installed folder, then configure the tool it requires.\n'
