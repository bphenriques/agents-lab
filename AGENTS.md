# Agent Instructions

agents-lab, a coding team for hermes-agent. Overview in [README.md](./README.md).

- Public repo. Nothing personal: no names, hosts, credentials or URLs of real hosts. The host supplies those through `facts`.
- The definition is a plain function of `pkgs` and `facts`. It never names a host, network or secret backend.
- Plain punctuation, no em-dashes. Succinct prose; comments only for the why.
- `nix flake check` evaluates the whole definition.
- The owner's dotfiles consume this flake as the `agents-lab` input. Test a change there with `--override-input agents-lab <this checkout>`, then push here and `nix flake update agents-lab` there.
