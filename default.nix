# agents-lab's definition for hermes-agent. See ./README.md.
{ pkgs, lib, facts }:
let
  skills = pkgs.linkFarm "agents-lab-skills" {
    claude = ./skills/claude;
    forge = ./skills/forge;
  };
  engineering = builtins.readFile ./persona/engineering.md;
in
{
  soul = builtins.readFile ./persona/SOUL.md + "\n" + engineering;
  workspace = builtins.readFile ./persona/workspace.md;
  # Claude Code's user-level context (~/.claude/CLAUDE.md): the standards Lab works by.
  inherit engineering;

  settings = {
    # Webapp and app sessions take the `cli` set; every platform gets the same one, so a conversation moved keeps it.
    platform_toolsets = lib.genAttrs [ "api_server" "cli" "cron" ] (_: [
      "terminal" "file" "todo" "clarify" "memory" "session_search" "vision" "skills"
    ]);

    # "auto" hides tools behind a search indirection, and the local model then drops their required arguments.
    tools.tool_search.enabled = "off";

    terminal.cwd = facts.workspaceRoot;

    skills = {
      external_dirs = [ "${skills}" ];
      # Skills are written in this repo. The local model's own proposals wait for `/skills approve`.
      write_approval = true;
      creation_nudge_interval = 0;
    };
    curator.enabled = false;
  };
}
