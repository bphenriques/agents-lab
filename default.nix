# agents-lab's definition for hermes-agent. See ./README.md.
{ pkgs, lib, facts }:
let
  skills = pkgs.linkFarm "agents-lab-skills" {
    claude = ./skills/claude;
    forge = ./skills/forge;
  };
  engineering = builtins.readFile ./persona/engineering.md;

  # `nix` comes from the host's PATH: the store's client must match its daemon.
  inDevshell = pkgs.writeShellApplication {
    name = "in-devshell";
    runtimeInputs = [ pkgs.git ];
    text = builtins.readFile ./scripts/in-devshell.sh;
  };
  # The servers Hermes may start, by its server id, from the binary a repository's dev shell provides; the repository
  # decides which it has. Another language: add its id here.
  languageServers = {
    ty = "ty";
    pyright = "pyright-langserver";
    yaml-language-server = "yaml-language-server";
    bash-language-server = "bash-language-server";
    nixd = "nixd";
  };
in
{
  soul = builtins.replaceStrings [ "@name@" ] [ facts.name ] (builtins.readFile ./persona/SOUL.md) + "\n" + engineering;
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

    # Language servers come from each repository's dev shell, never downloaded; a missing one is proposed there.
    lsp = {
      install_strategy = "manual";
      trusted_workspaces = [ facts.workspaceRoot ];   # the agent's own clones: their .venv may load
      warmup_timeout = 60;          # a repository's first `nix print-dev-env`
      broken_retry_seconds = 600;   # picks up a server once the dev shell gains it
      # Hermes runs only a built-in server's first command word, with its own arguments: one launcher per server.
      # Not one is disabled: the dev shell decides which run (disabling pyright would also disable ty, its stand-in).
      servers = lib.mapAttrs (id: binary: {
        command = [ "${pkgs.writeShellScript id ''exec ${lib.getExe inDevshell} ${binary} "$@"''}" ];
      }) languageServers;
    };
  };
}
