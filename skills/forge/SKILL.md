---
name: forge
description: Change a repository on the forge and open a pull request. Load before any change to a repository.
---

# Forge

## Repository

- Clone from the forge named in the workspace's AGENTS.md into the workspace, once per repository.
- Work on a branch `agent/<topic>`, never on `main`.
- Read the repository's AGENTS.md before changing anything: its checks and its pull request rules.

## Checks

- Run the checks the repository's AGENTS.md names. With a `flake.nix`, run them in its shell: `nix develop -c <check>`.
- A check that cannot run is reported as not run, never verified by hand.

## Pull request

```sh
git push origin HEAD:refs/for/main -o topic=<topic> -o title="<title>" -o description="<body>"
```

- The description is one line: push options cannot carry newlines.
- A second push with the same topic updates its pull request. Confirm the pull request holds your commit:
  `git ls-remote origin refs/pull/<n>/head` equals `git rev-parse HEAD`.

## Report

- What changed, and the pull request.
- Who did it: you, or Claude Code and why. Say so if Claude was unavailable.
- The checks: run and their result, or not run and why.
- Friction: what this skill or the machine got wrong, if anything.
