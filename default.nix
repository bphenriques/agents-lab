# agents-lab's definition for hermes-agent. See ./README.md.
{ pkgs, lib, facts }:
let
  skills = pkgs.linkFarm "agents-lab-skills" {
    delegate = ./skills/delegate;
  };
in
{
  soul = builtins.readFile ./persona/SOUL.md;
  workspace = builtins.readFile ./persona/workspace.md;
  # The executors' user-level context: Claude Code's ~/.claude/CLAUDE.md, omp's ~/.omp/agent/AGENTS.md.
  engineering = builtins.readFile ./persona/engineering.md;

  settings = {
    # Webapp and app sessions take the `cli` set; every platform gets the same one, so a conversation moved keeps it.
    platform_toolsets = lib.genAttrs [ "api_server" "cli" "cron" ] (_: [
      "terminal" "file" "delegation" "todo" "clarify" "memory" "session_search" "vision" "skills"
    ]);

    terminal.cwd = facts.workspaceRoot;
    skills.external_dirs = [ "${skills}" ];
  };
}
