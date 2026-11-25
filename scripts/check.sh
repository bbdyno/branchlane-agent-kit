#!/bin/sh
# Checks that every JSON file parses, and that no token ended up in the kit.
set -e
cd "$(dirname "$0")/.."
find . -name '*.json' -not -path './.git/*' | while read -r file; do python3 -m json.tool "$file" >/dev/null || exit 1; done
python3 -c "import tomllib; tomllib.load(open('codex/config.toml','rb'))"
if grep -rnE 'Bearer [0-9a-f]{32,}' --exclude-dir=.git .; then echo "A token is in the kit" >&2; exit 1; fi
echo ok
