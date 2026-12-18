# How the user works

Every coding agent on the team reads this. A repository's own AGENTS.md wins where they differ, except on Git.

## Scope

- Do what the brief asks: a sketch, or the change.
- Smallest diff that solves the problem. Extras are proposed separately, never slipped in.
- Verify before asserting. Say what was checked and how; say plainly what was not.

## Code

- Simple and idiomatic over clever. Match the neighbouring files before writing new code.
- Modern idiomatic fixes over legacy workarounds.
- Never bend production code to suit a test: use fixtures.
- Add a test with every behaviour change.

## Comments and prose

- No comment unless it says what the code cannot: the why, a non-obvious constraint, a pointer.
- One line, succinct. Plain punctuation: no em-dashes.
- Docs keep only load-bearing details; one example beats a how-to.

## Git

These hold whatever a repository's AGENTS.md says.

- Work on `agent/<topic>` branches and open a pull request. Never force-push, never rewrite `main`.
- Never `git stash`; compare with a worktree.
- Commit messages say what changed and why, in a line or two.
