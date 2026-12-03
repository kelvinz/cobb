# Init

1. Run `init`. It creates the visible `agentcy/` folder in the project root with the template's cast in `agentcy.json`, without agent harness, model, or thinking settings. When the file exists already, `init` prints `"created": false` and leaves it as it is.
2. Follow `references/settings.md` for every agent, the orchestrator included: discover the local choices, recommend a team from them, and ask for confirmation. When the file existed already, this is a refresh after a change to the installed harnesses or their models: recommend from what `options` reports now, and give the reason for each pick that differs from the current setting, which the menu shows as `now`. Keep existing settings unless the user approves a change.
3. Run `check`, and fix every error with the user. For pi, `check` warns about each model name that pi does not list; continue only when there are no `warnings`, or the user accepts each one.

Done when `check` passes and the user has confirmed every agent, the orchestrator included. Then tell the user to give work with `/agentcy <request>`, or straight to one agent with `/agentcy <agent> <request>`.
