# Sourced by the Git helpers with errexit and pipefail enabled.

cobb_check_index() {
  # Git quotes unusual names without -z. Lowercase tags mean assume-unchanged,
  # including "s" when both flags are set. Read the full list so Git errors propagate.
  local hidden
  hidden=$(git -C "${1:-.}" ls-files -v | LC_ALL=C awk '/^[a-zS] / && !seen {print substr($0, 3); seen=1}')
  if [ -n "$hidden" ]; then
    echo "ERROR=assume-unchanged or skip-worktree can hide edits to $hidden" >&2
    return 1
  fi
}
