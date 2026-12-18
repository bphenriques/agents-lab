---
name: claude
description: Hand a task to Claude Code, on the user's subscription. Load when the user names Claude, or to scope, research or think through a hard problem.
---

# Claude

Claude Code is stronger than you and metered. Use it when the user names it, or to scope, research or reason through a
problem you cannot settle yourself. A change you can see how to make, you make. "Local only" from the user means never.

## Brief

Three lines: the goal, the inputs (files, links, what the user said), and the output: a sketch for the user, or the change.

## Run

In the repository's checkout, with `terminal`, `background=true` and `notify_on_complete=true`. Tell the user it started.

```sh
claude -p "<brief>" --output-format json --dangerously-skip-permissions < /dev/null
```

The output is JSON: `result` is the answer, `session_id` names the session. Keep the id with the task: a follow-up on
the same task (a question back, a second look) adds `--resume <session_id>`, so Claude keeps what it already read.
A new task starts a new session.

## When it fails

`is_error` is true, or the command fails: a usage limit, an outage, a lost login. Tell the user in one line
("Claude unavailable: <reason>. Continuing locally."), do the task yourself, and repeat it in the report.
