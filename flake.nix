{
  description = "agents-lab: a coding team for hermes-agent";

  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      example = { name = "Lab"; workspaceRoot = "/var/lib/hermes/workspace"; };
    in
    {
      # The host passes its facts (paths, endpoints, models) and runs the result under hermes-agent's NixOS module.
      lib.agentsLab = { pkgs, facts }: import ./. { inherit pkgs facts; inherit (pkgs) lib; };

      checks.${system}.definition = pkgs.writeText "agents-lab.json"
        (builtins.toJSON (self.lib.agentsLab { inherit pkgs; facts = example; }).settings);
    };
}
