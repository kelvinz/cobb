# Automatic Review Repairs

After normal `commit`, `finalise`, or `hotfix` receives a review report, run this repair workflow. Before finalise rebases, load only History Rewrite Safety below. Review itself stays read-only; an explicit review-only request takes precedence.

Fix blockers and suggestions automatically when the solution is clear and within the approved scope. **Process suggestions-only reports too, even when `Good to commit: Yes`.** A useful suggestion is work to complete, not an opt-in task. Routine repairs and safe local commit updates need no further approval; ask only for the decisions listed below.

Normal `commit` and `finalise` fold both blocker and suggestion repairs into the commits whose intent they correct, including approved commits from earlier runs. The target is not limited to the latest commit or the current session. Caller `hotfix` runs this loop with the Repair Loop Changes in `references/hotfix.md`.

## Decisions That Need the User

Ask only when proceeding requires:

- a product, scope, public-interface, security, cost, or irreversible-data decision not already settled
- resolving conflicting requirements or obtaining required evidence/access that is unavailable
- handling unrelated user changes or choosing a commit for a repair with no clear home
- changing the history plan because the folding safety checks below fail

Use the shared numbered-choice format for that decision. For scope changes, confirm the affected PRD requirements through `prd` before implementation. A blocker cannot be deferred to obtain a passing review; a non-blocking suggestion may be deferred only by an explicit user decision.

## Loop Bound

Repair every finding, including findings a later review raises against your own repairs. Run at most three repair passes. If findings remain after the third pass, pause and report them with the evidence gathered and the decision or input needed.

## Repair Loop

1. **Check the starting state.** Require a usable review report for the current branch, HEAD, and comparison base or staged tree, with a matching worktree. If the reviewed state changed, refresh the review before editing. A target movement or sync requirement under caller `finalise` returns to finalise's preparation step with the confirmed bundle and scope; it is not a code repair. For other callers, or an unresolved base or unrelated work, pause for that issue instead of inventing a code fix.
2. **Account for every finding.** Check each `B#`, `S#`, and linked `E#` against the code and requirements. Run available missing checks. Close disproved, duplicate, or already-resolved findings with evidence. Plan repairs under Loop Bound; identify only the decisions that actually need the user. If no repairs remain, go to Completion; first refresh the report if new evidence changes its verdict.
3. **Choose each repair's commit.** Use the reviewed diff and history to find the commit whose intent covers the repair. Check the full rewrite range under History Rewrite Safety before making changes. Resolve any scope or history decision first.
4. **Repair and verify.** Follow `references/implement.md` in review-repair mode on the same branch. Include tests, applicable PRD evidence, and durable context/README updates with the repair that caused them. Complete the relevant deterministic checks before folding or restaging.
5. **Fold the repairs.** Follow Commit Folding below and preserve separate commit intents rather than adding every repair to the latest commit.
6. **Review the result.** Run `review` again with the same comparison-base argument, caller, and delivery scope; retain a confirmed finalise target or direct-base session-start hash. Let review refresh and pin the base again. Replace the old review record with the new one and repeat this loop under Loop Bound. If a completed pass makes no progress on the same findings, pause with the failed evidence and the specific decision or input needed.

## History Rewrite Safety

Use these checks before automatic repair folding or a finalise rebase. Run `scripts/rewrite-check.sh <oldest-commit>`, with `--base <name>` for each extra base branch under Repo conventions in `tasks/context.md`. It prints the original HEAD for recovery (`ORIGINAL_HEAD`), applies the first four checks, and lists the range's commits as `COMMIT` lines; make the last check yourself from those lines. Record the original HEAD and the full range to rewrite. Every check must pass:

- The current branch is a feature branch.
- `git fetch --all --prune` succeeded in this pass, or `git remote` lists no remotes. A failed fetch is not proof that commits are unpublished.
- For every commit in the range, `git branch -a --contains <hash>` lists only the current branch and `git tag --contains <hash>` lists nothing.
- The range is linear: `git rev-list --merges <oldest-commit>^..HEAD` prints nothing, and `<oldest-commit>^` resolves.
- Every commit in the range belongs to the approved work being repaired or finalised. For earlier runs, use the recorded approval or the user's explicit confirmation of that range and scope; commit existence alone is not approval to rewrite it.

On failure, return to the caller for a different plan. Never force-push or discard work to make a rewrite possible.

## Commit Folding

Record each `B#` and `S#` repair's target commit before editing. Reuse this mapping across passes, updating target hashes after each rewrite; findings on a repair belong with that repair's original intent. Apply History Rewrite Safety to every commit from the oldest repair target through HEAD, including descendants that will also be rewritten. If a check fails, ask for a different plan and recommend approved atomic follow-up commits.

For an eligible range:

1. Stage only the verified repair hunks and their related tests/tracking updates.
2. For a repair to the latest commit, record the staged tree with `git write-tree`, then use `git commit --amend --no-edit`.
3. For earlier commits, create one `git commit --fixup=<target-hash>` per repair group. Once all groups are committed and the worktree is clean, record the repaired tree with `git rev-parse 'HEAD^{tree}'`, then run `GIT_SEQUENCE_EDITOR=true GIT_EDITOR=true git -c rebase.autoStash=false rebase -i --autosquash <oldest-target>^`.
4. Preserve each commit's original intent and message; revise a message only when needed to describe its repaired contents accurately. For a revised message, load the title and standard body rules in `references/templates/commit-rules.md`. A clear in-scope message correction needs no new approval. Leave temporary `fixup!` messages in Git's format; they disappear during autosquash. If a repair depends on later work and cannot fit its proposed commit, regroup it or ask for a follow-up commit rather than leaving an intermediate commit broken.
5. Confirm the folded tree equals the verified repaired tree from before folding, all intended changes remain, and no temporary fixup commits remain. Run relevant checks for each rewritten commit. On the final tree, run only the normal checks that have no reusable result under the router's Claim only verified results rule.
6. On a rebase conflict, abort the rebase, preserve the repair commits, and report the unresolved grouping/history decision. Leave unrelated changes untouched.

If the user chooses follow-up commits instead, use the normal commit proposal/approval workflow for those groups, then return here for re-review without starting a second repair loop.

## Completion

Finish only when the worktree matches the reviewed state, the latest review returns `Good to commit: Yes`, and every finding is verified as resolved, dismissed with evidence, or deferred by an explicit user decision. A passing verdict with open suggestions continues the loop. For normal `commit` and `finalise`, every repair must be folded into its mapped commit, or included in an explicitly approved follow-up commit; no temporary fixups or uncommitted repairs may remain. For `hotfix`, every repair must be staged in the reviewed pending tree; return it uncommitted to the caller's Commit Check. No required evidence may remain missing.

Report the repaired findings, any dismissed/deferred items, old-to-new commit hashes, checks run, the final reviewed base and HEAD, and any guardrail proposal from Recurring Findings below.

- **Called by normal commit on a feature branch:** end here. Recommend `/cobb commit finalise` when every story, acceptance criterion, and task in the active PRD is checked; otherwise list the open items and recommend `/cobb implement`. Finalise runs only when the user calls it.
- **Called by finalise:** return the new review record to the pending finalise step. Keep any confirmed decision bundle and completed closeout work; finalise resumes at its pending step.
- **Called by normal commit on a base branch:** conclude the review without offering finalise. Publishing remains a separate, explicitly approved action.

## Recurring Findings

When the same finding class appears in more than one pass, or matches a class already recorded in `tasks/context.md` from an earlier session, propose a guardrail instead of relying on the next review to catch it again.

- A mechanical rule (a fixed syntactic pattern, a banned API, an import shape, a file-location rule) gets a deterministic check. Pick the strongest mechanism the situation allows: a type that makes the wrong state unrepresentable, then a lint rule or banned API that fails CI, then a canonical helper, then a runtime check. Agents copy whatever the surrounding code does, so a weaker guard becomes the next template.
- A judgement call (cross-file consistency, matching surrounding style) stays a review rule under Repo conventions in `tasks/context.md`.

List the proposal in the completion report as a recommended follow-up. Adding the check is its own commit or PRD, outside this repair loop, so the caller's own choice block stays the only one.
