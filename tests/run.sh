#!/usr/bin/env bash
# Every test of the library on its own: tests/run.sh
set -uo pipefail
cd "$(dirname "$0")/.."
fails=0
typst compile --root . tests/fixtures/booklet.typ tests/fixtures/booklet.pdf || fails=1
for f in showcase.typ smoke/*.typ tests/*.typ; do
  if err="$(typst compile --root . "$f" -f pdf /dev/null 2>&1)"; then echo "  ok    $f"
  else echo "  FAIL  $f"; grep -A6 '^error' <<<"$err"; fails=1; fi
done
tests/output.sh || fails=1
exit $fails
