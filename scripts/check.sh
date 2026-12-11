#!/usr/bin/env bash
# One command before every commit: skill validation (frontmatter, paths, /airl-* links,
# bash -n, shellcheck, node --check) and a smoke run of the airl-firebase CLI.
#   bash scripts/check.sh
# Needs python3 and node 20+. shellcheck is used when installed (pip install -r requirements-dev.txt).
set -euo pipefail
cd "$(dirname "$0")/.."
ROOT="$PWD"
CLI="$ROOT/skills/airl-architecture/scripts/airl-firebase.mjs"

echo "== validate skills"
"${PYTHON:-python3}" scripts/validate_skills.py

echo "== airl-firebase smoke run (offline, in a temp folder)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
cd "$TMP"
node "$CLI" help > help.txt
grep -q "AIRL Firebase CLI" help.txt || { echo "help output changed"; exit 1; }
if node "$CLI" no-such-command > /dev/null; then echo "unknown command must exit non-zero"; exit 1; fi
node "$CLI" example > /dev/null
node -e 'const fs=require("fs"); for (const f of ["seed/data.json","seed/users.json"]) JSON.parse(fs.readFileSync(f,"utf8"));'
echo "help, unknown command and example work"

echo "== all checks passed"
