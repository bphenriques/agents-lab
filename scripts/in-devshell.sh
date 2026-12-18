# Runs a command in the dev shell of the repository it starts in, or as is where there is none.
# The shell's hook prints to stderr: a language server's stdout is its protocol.
root="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
if [ -f "$root/flake.nix" ]; then
  set +eu
  # shellcheck disable=SC1090
  . <(nix print-dev-env "$root") >&2
fi
exec "$@"
