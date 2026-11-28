{ config, lib, pkgs, ... }:

let
  cfg = config.programs.raddebugger;
in
{
  options.programs.raddebugger = {
    enable = lib.mkEnableOption "Raddebugger debugger";

    release = lib.mkEnableOption "Build the release version";
  };

  config = lib.mkIf cfg.enable {
    home.packages = [
      (pkgs.callPackage ../pkgs/raddebugger.nix { inherit (cfg) release; })
    ];
  };
}
