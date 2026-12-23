#!/bin/bash
# Proves src/main.rt and, only if that works, runs it.
cd "$(dirname "$0")" || exit 1

if ! bazel build //:first; then
  printf '\nNot proved, so nothing ran. The reason is above.\n'
  exit 1
fi
bazel-bin/first
printf '\nProved, then run. The program answered %s.\n' "$?"
