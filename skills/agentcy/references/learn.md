# Learn

1. Do step 1, items 1–2. When the completion checks below already pass, say there is nothing to learn or clean up, and stop.
2. Run `run learn`, spawn the learner (first ask about its setting as in `references/settings.md` when it has none), and send it a brief that names the feedback file, the lessons folder, and the limits and `unread_lessons` from `check`. This includes cleanup when no feedback is waiting. The learner removes each line it handles from the feedback file; leave that job to it.
3. Show the user the learner's **Lessons changed** and **Proposals**. Resolve its blockers as in step 4; removing an unused lessons file needs the user's approval. Keep new checks, team settings and prompt changes as proposals until the user approves them. Run `check` again; send any remaining cleanup to the same learner, or report the decision waiting on the user. `close` the learner when the completion checks pass.

Done when `check` shows `feedback.waiting` 0, no lessons file over its limit, and an empty `unread_lessons`. `unread_lessons` lists each lessons file that has no agent's name, such as a copy's `arya2.md` or the file of a renamed agent, because no agent reads it.
