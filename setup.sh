#!/bin/bash
# Downloads a ready-built Rattle compiler into toolchain/ and checks it.
set -euo pipefail
cd "$(dirname "$0")"

VERSION=0.2.0
ARCHIVE=rattle-$VERSION-linux-x86_64.tar.gz
URL=https://github.com/rattle-tools/rattle-toolchain/releases/download/v$VERSION/$ARCHIVE
ARCHIVE_SHA256=a6bd5c569f2d0d807fcdf1638fa00a08abf07a3fa051013fc587f759c2a55da7
# Rattle School built the same compiler from Anthropic's source, commit 3237c14.
COMPILER_SHA256=f33002fbf311d44a0c1d4df229dbcbed5bdb06e401a992fb12f615fdc35747e0

stop() { echo "setup: $*" >&2; exit 1; }
matches() { echo "$1  $2" | sha256sum --check --status 2>/dev/null; }

[ "$(uname -s) $(uname -m)" = "Linux x86_64" ] ||
  stop "Rattle needs x86-64 Linux. This is $(uname -s) $(uname -m). Try https://play.rattle.school/ instead."
grep -qm1 avx2 /proc/cpuinfo || stop "this processor has no AVX2, which Rattle needs."
for tool in curl gcc git python3 bazel; do
  command -v "$tool" >/dev/null || stop "$tool is missing. See \"What you need\" in README.md."
done

if matches "$COMPILER_SHA256" toolchain/rattle/build/rattle; then
  echo "setup: the compiler is already here, and its hash matches."
  exit 0
fi
[ ! -e toolchain ] || stop "toolchain/ is here, but its compiler is not the expected one. Delete the folder and run this again."

rm -rf toolchain.tmp
mkdir toolchain.tmp
trap 'rm -rf toolchain.tmp' EXIT
echo "setup: downloading $ARCHIVE (105 MB)"
curl -fL --retry 3 -o "toolchain.tmp/$ARCHIVE" "$URL"
matches "$ARCHIVE_SHA256" "toolchain.tmp/$ARCHIVE" || stop "the archive's hash is wrong. Nothing was installed."
mkdir toolchain.tmp/unpacked
tar -xzf "toolchain.tmp/$ARCHIVE" -C toolchain.tmp/unpacked --strip-components=1
matches "$COMPILER_SHA256" toolchain.tmp/unpacked/rattle/build/rattle || stop "the compiler's hash is wrong. Nothing was installed."
mv toolchain.tmp/unpacked toolchain
echo "setup: done. Both hashes match. Next: bazel build //:first && bazel-bin/first; echo \$?"
