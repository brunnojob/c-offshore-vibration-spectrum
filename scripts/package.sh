#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

rid=${1:?Usage: scripts/package.sh RID}
case "$rid" in
  linux-x64|linux-arm64|osx-x64|osx-arm64) ext=; suffix=.tar.gz ;;
  win-x64) ext=.exe; suffix=.zip ;;
  *) printf 'Unsupported platform: %s\n' "$rid" >&2; exit 2 ;;
esac

stage=$(mktemp -d)
trap 'rm -rf -- "$stage"' EXIT
output_dir="$PWD/dist/release"
mkdir -p "$output_dir"

link=()
[[ "$rid" == osx-* ]] || link+=(-static)
${CC:-cc} -std=c17 -Wall -Wextra -Werror -pedantic -O2 src/main.c ${link[@]+"${link[@]}"} -lm -o "$stage/vibration-spectrum$ext"
"$stage/vibration-spectrum$ext" --self-test
"$stage/vibration-spectrum$ext" --demo --fast
"$stage/vibration-spectrum$ext" < examples/input.txt

cp LICENSE "$stage/LICENSE"
target="$output_dir/vibration-spectrum-$rid$suffix"
if [[ "$rid" == win-* ]]; then
  python -m zipfile -c "$target" "$stage"/*
else
  tar -czf "$target" -C "$stage" .
fi

python - "$target" <<'PYTHON'
from hashlib import file_digest
from pathlib import Path
import sys

archive = Path(sys.argv[1])
with archive.open("rb") as stream:
    digest = file_digest(stream, "sha256").hexdigest()
archive.with_name(archive.name + ".sha256").write_text(
    f"{digest}  {archive.name}\n", encoding="ascii", newline="\n"
)
PYTHON
