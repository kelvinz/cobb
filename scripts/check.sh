#!/usr/bin/env bash
# Run all offline checks, even if one suite fails.
set -euo pipefail
cd "$(dirname "$0")/.."
scratch=$(mktemp -d "$PWD/skill-check-XXXXXXXX")
trap 'rm -rf "$scratch"' EXIT
export TMPDIR="$scratch" GIT_CEILING_DIRECTORIES="$scratch"
export PYTHONDONTWRITEBYTECODE=1 GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1

# The eval runner requires its results outside its source tree. Keep both
# inside this disposable directory so a check leaves no fixtures behind.
mkdir -p "$scratch/source/tests"
cp -R evals skills "$scratch/source/"
cp tests/evals.py "$scratch/source/tests/"

failed=""
run_suite() {
  printf '\nRunning %s\n' "$2"
  "$@" || failed="$failed $2"
}

run_suite bash tests/scripts.sh
run_suite python3 tests/skill.py
run_suite python3 tests/agentcy.py
cd "$scratch/source"
run_suite python3 tests/evals.py

if [ -n "$failed" ]; then
  echo "Failed suites:$failed" >&2
  exit 1
fi
echo "All offline checks passed."
