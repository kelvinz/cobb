# Direct

The user gives the work to one agent: their words are the brief, and they judge the result.

1. Do step 1, items 1–2. When the agent has `tools` and the user named none, list the tools with their `use` and ask which one. When it has no setting, ask about it in the same message (`references/settings.md`).
2. Run `run <slug>`. Spawn as in step 3, then write the user's words unchanged to `<name>-1.md` in the run folder, using the returned name.
3. `send` and `wait` as in steps 3 and 4; a `blocked` agent or a missing result goes to the user the same way.
4. Show the user the result path and its Status and Changed lines. Record the user's verdict and corrections as in step 6. A follow-up goes to the same agent, unchanged, as `<name>-<n+1>.md`.
5. When the user says the work is done, `close` the agent.

Done when the agent is closed and the user's feedback is recorded.
