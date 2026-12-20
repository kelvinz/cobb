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

cobb_review_policy() {
  # Return only the blob id. The candidate worktree cannot replace these rules.
  local entry mode kind blob path
  entry=$(git ls-tree "$1" -- REVIEW.md)
  if [ -z "$entry" ]; then
    echo "REVIEW_POLICY=none"
    return
  fi
  read -r mode kind blob path <<< "$entry"
  if [[ $mode != 100* || $kind != blob ]]; then
    echo "ERROR=REVIEW.md at $1 must be a regular file" >&2
    return 1
  fi
  echo "REVIEW_POLICY=$blob"
}
