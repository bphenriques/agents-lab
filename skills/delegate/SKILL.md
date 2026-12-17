---
name: delegate
description: Route coding work to Claude Code (scoping, research, reasoning) or omp on the local model (implementation). Load before any work in a repository.
---

# Delegate

You coordinate. Executors do the work inside a checkout under the workspace; you brief them, watch, and report.

## Pick the executor

- Scoping, research, design, review, hard reasoning: Claude Code.
- Implementing an agreed change, fixing tests, running checks: omp on the local model.
- The user names one: use it.
- Claude Code fails with a usage or rate limit: say so in one line and give the task to omp.

## Brief

Every brief has three lines: the goal, the inputs (files, links, what the user said), and when it is done.

## Run

Run the executor in the repository with `terminal`, `background=true` and `notify_on_complete=true`, then tell the user it
started. One task per repository at a time.

```sh
claude -p "<brief>" --dangerously-skip-permissions
omp -p "<brief>"
```

## Repositories

- Clone from the forge named in the workspace's AGENTS.md into the workspace, once per repository.
- Work on a branch `agent/<topic>`, never on `main`.
- Before reporting, run the checks the repository's AGENTS.md names.
- Open a pull request by pushing to the forge's review ref:
  `git push origin HEAD:refs/for/main -o topic=<topic> -o title="<title>"`.
- Report: what changed, the checks' result, the pull request.
