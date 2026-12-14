{
  pkgs,
  lib,
  config,
  inputs,
  ...
}:
{
  imports = [ inputs.reaper-flake.homeModules.reaper ];

  options.modules.reaper = {
    enable = lib.mkEnableOption "Enables reaper";
  };

  config = lib.mkIf config.modules.reaper.enable {
    home.packages = with pkgs; [
      qjackctl
      # guitarix
    ];
    programs.reaper = {
      enable = true;
      extensions = {
        reapack.enable = true;
        sws.enable = true;
      };
    };  
    

  };
}
