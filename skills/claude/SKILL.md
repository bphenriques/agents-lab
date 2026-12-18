---
name: claude
description: Hand a task to Claude Code, on the user's subscription. Load only when the user asks for Claude in this task.
---

# Claude

Claude Code is metered: it runs only when the user asks for it, for the part they ask (scope it, review it, build it).
Everything else stays with you.

## Model

The user may name one ("use Claude Opus", "with sonnet"): pass it as `--model <name>`, lower case (`opus`, `sonnet`,
`haiku`, or a full model id). Unnamed, omit the flag and Claude Code uses its default.

## Brief

Three lines: the goal, the inputs (files, links, what the user said), and the output: a sketch for the user, or the change.

## Run

In the repository's checkout, with `terminal`, `background=true` and `notify_on_complete=true`. Tell the user it started.

```sh
claude -p "<brief>" [--model <name>] --output-format json --dangerously-skip-permissions < /dev/null
```

The output is JSON: `result` is the answer, `session_id` names the session. Keep the id with the task: a follow-up on
the same task (a question back, a second look) adds `--resume <session_id>`, so Claude keeps what it already read.
A new task starts a new session.

## When it fails

`is_error` is true, or the command fails: a usage limit, an outage, a lost login. Tell the user in one line
("Claude unavailable: <reason>. Continuing locally."), do the task yourself, and repeat it in the report.
