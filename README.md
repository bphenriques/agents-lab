# agents-lab

A coding team for [hermes-agent](https://github.com/NousResearch/hermes-agent): a coordinator the user talks to from a phone, delegating scoping and research to Claude Code and implementation to a local coding agent.

This repo is the team's definition: persona, skills and tool policy. The host runs it and owns the model, network, mounts and state.

```nix
lab = inputs.agents-lab.lib.agentsLab {
  inherit pkgs;
  facts.workspaceRoot = "/var/lib/hermes/workspace";
};
```

Then `lab.soul`, `lab.workspace` and `lab.settings` feed `services.hermes-agent`; `lab.engineering` is the executors' shared context ([`persona/engineering.md`](./persona/engineering.md)).
