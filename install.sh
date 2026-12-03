#!/usr/bin/env bash
# Install the skills into a mini_harness home and enable them globally.
set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
HOME_DIR="${MINIHARNESS_HOME:-$HOME/.miniharness}"
SKILL_DIR="$HOME_DIR/skills"

mkdir -p "$SKILL_DIR"
cp -R "$HERE"/skills/. "$SKILL_DIR"/

python3 - "$HOME_DIR" <<'PY'
import json
import os
import sys

home = sys.argv[1]
path = os.path.join(home, "settings.json")
data = {}
if os.path.exists(path):
    try:
        with open(path, encoding="utf-8") as fh:
            data = json.load(fh)
    except (OSError, ValueError):
        data = {}
if not isinstance(data, dict):
    data = {}

names = [
    "chinese-novelist",
    "novel-outline",
    "novel-expand",
    "novel-cowrite",
    "novel-deslop",
    "novel-aidetect",
    "novel-human",
]
old = data.get("skills_auto") if isinstance(data.get("skills_auto"), list) else []
data["skills_auto"] = list(dict.fromkeys([*old, *names]))

os.makedirs(home, exist_ok=True)
with open(path, "w", encoding="utf-8") as fh:
    json.dump(data, fh, ensure_ascii=False, indent=2)

print(f"installed skills into {os.path.join(home, 'skills')}")
print("enabled in skills_auto: " + ", ".join(names))
PY

echo "Done. New conversations (or the next task in an open one) will see the skills."
echo "If the desktop app uses an SSH workspace, run this script on that host, or copy"
echo "$SKILL_DIR to the same path on the host."