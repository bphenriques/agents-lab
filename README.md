# agents-lab

A coding team for [hermes-agent](https://github.com/NousResearch/hermes-agent): an engineer the user talks to from a phone. It works on the local model and hands scoping, research and hard problems to Claude Code.

This repo is the team's definition: persona, skills and tool policy. The host runs it and owns the model, network, mounts and state.

```nix
lab = inputs.agents-lab.lib.agentsLab {
  inherit pkgs;
  facts = { name = "Lab"; workspaceRoot = "/var/lib/hermes/workspace"; };
};
```

Then `lab.soul`, `lab.workspace` and `lab.settings` feed `services.hermes-agent`; `lab.engineering` is Claude Code's user-level context ([`persona/engineering.md`](./persona/engineering.md)).

- [`claude`](./skills/claude/SKILL.md): when and how to hand a task to Claude Code, and what happens when it is unavailable.
- [`forge`](./skills/forge/SKILL.md): branch, checks, pull request, report.
