{
  description = "RAD Debugger flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };
  };

  outputs = inputs@{ flake-parts, ... }: flake-parts.lib.mkFlake { inherit inputs; } {
    systems = [ "x86_64-linux" ];

    perSystem = { pkgs, ... }: {
      packages.raddebugger = pkgs.callPackage ./pkgs/raddebugger.nix { };
      packages.default = pkgs.callPackage ./pkgs/raddebugger.nix { };
    };

    flake.homeModules.raddebugger = ./modules/raddebugger.nix;
  };
}
