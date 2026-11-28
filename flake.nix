{
  description = "Raddebugger flake";

  inputs = {
    systems.url = "github:nix-systems/default";
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };
  };

  outputs = inputs@{ systems, flake-parts, ... }: flake-parts.lib.mkFlake { inherit inputs; } {
    systems = import systems;

    perSystem = { pkgs, ... }: {
      packages.raddebugger = pkgs.callPackage ./pkgs/raddebugger.nix { };
      devShells.default = pkgs.mkShell {
        packages = with pkgs; [ ];
      };
      imports = [ ./pkgs/raddebugger.nix ];
    };

  };
}
