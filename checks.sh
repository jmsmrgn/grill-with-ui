#!/usr/bin/env bash
set -uo pipefail

mkdir -p logs

fail=0

record() {
  name="$1"
  shift
  status=0
  {
    echo "$ $*"
    "$@" 2>&1 || status=$?
    echo "exit=$status"
  } > "logs/$name.txt"
  if [ "$status" -eq 0 ]; then
    echo "PASS $name"
  else
    echo "FAIL $name"
    fail=1
  fi
}

if [ -f package.json ]; then
  record bun-test bun test
  if grep -Eq '"build"[[:space:]]*:' package.json; then
    record build bun run build
  fi
  if grep -Eq '"e2e"[[:space:]]*:' package.json; then
    record e2e bun run e2e
  fi
else
  record diff-check git diff --check
fi

exit $fail
