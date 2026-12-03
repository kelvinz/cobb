# Usage limits

A usage limit applies per provider. Find the reset time on the agent's screen, then ask the user:

```
Arya hit her usage limit. It resets at 15:40.
0 — move the work to Trinity (recommended: another provider, and her use covers it)
1 — wait for the reset, then Arya continues where she stopped
2 — stop here and report what is done
```

- **Move:** offer an agent that is `installed` in `check`, uses a different provider, and has a `use` that covers the work. Send it a brief that names the first agent's result file, if any, and what is already done. When no agent fits, leave this option out.
- **Wait:** leave the agent open, so it keeps its work. Tell the user the reset time, and end your turn. When the user says to continue, send the same agent a follow-up brief to continue.
- Never move work to another model without the user's answer: it changes cost and quality.
