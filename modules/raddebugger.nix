{ config, lib, pkgs, ... }:

let
  cfg = config.programs.raddebugger;
  pkg = pkgs.callPackage ../pkgs/raddebugger.nix { };
in
{
  options.programs.raddebugger = {
    enable = lib.mkEnableOption "Raddebugger debugger";
  };

  config = lib.mkIf cfg.enable {
    home.packages = [ pkg ];
  };
}
