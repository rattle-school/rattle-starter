#!/bin/bash
# Follows the README from start to finish: the program is proved and returns 7,
# and the broken version is rejected before anything runs. For this repository only.
set -euo pipefail
cd "$(dirname "$0")/.."
good='if x < y { y } else { x }'
bad='if x < y { x } else { y }'
main=src/main.rt
log=$(mktemp)

./setup.sh
grep -qF "$good" "$main"
bazel build //:first
status=0; bazel-bin/first || status=$?
[ "$status" = 7 ] || { echo "check: expected 7, got $status"; exit 1; }

cp "$main" "$log.rt"
trap 'cp "$log.rt" "$main"; rm -f "$log" "$log.rt"' EXIT
sed -i "s/$good/$bad/" "$main"
grep -qF "$bad" "$main"
if bazel build //:first >"$log" 2>&1; then echo "check: the broken version was accepted"; exit 1; fi
grep -F 'the goal does not follow' "$log" || { cat "$log"; echo "check: it failed for another reason"; exit 1; }
grep -F 'known.args.x' "$log"
echo "check: the correct version is proved and returns 7, and the broken one is rejected."
