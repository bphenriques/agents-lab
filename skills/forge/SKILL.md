---
name: forge
description: Change a repository on the forge and open a pull request. Load before any change to a repository.
---

# Forge

## Repository

- Clone from the forge named in the workspace's AGENTS.md into the workspace, once per repository.
- Every task starts fresh: `git fetch origin && git switch -c agent/<topic> origin/main`. Never `main`, never a
  branch left from another task.
- Read the repository's AGENTS.md before changing anything: its checks and its pull request rules.

## Tools

- The repository's dev shell (`flake.nix`) is where its tools live; your language servers start in it too. Outside it
  even `python` or `uv` may be missing.
- Right after branching, enter it once; its first build can take minutes. Your editor starts these language servers
  from the shell when it has them, so list which it has:
  `nix develop -c sh -c 'command -v ty pyright-langserver yaml-language-server bash-language-server nixd'`.
  A server the repository chooses outside this list: name it under Friction.
- A one-off tool to explore: `nix shell nixpkgs#<tool> -c <command>`.
- A language the repository is written in with no language server in its shell: propose one in this pull request,
  whatever the task. The repository decides which; follow its AGENTS.md and existing tools.
- A tool the work or the checks depend on: add it to the dev shell. Each addition is its own commit, named in the report.
- A gap no dev shell can fill: name it under Friction.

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

- First line, always: who did it. "Local", or which part Claude Code did and with which model ("Claude (opus) scoped,
  local built"). Say so if Claude was unavailable.
- What changed, and the pull request.
- The checks: run and their result, or not run and why.
- Dev environment: which language servers the shell has and lacks (from the check after branching), and what would
  have made this task easier (a tool, a server, a faster check). Each proposal is a commit in this pull request, or a
  line here for the user to decide.
- Friction: what this skill or the machine got wrong, if anything.
