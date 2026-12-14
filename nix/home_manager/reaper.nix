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
      guitarix
      neural-amp-modeler-lv2 # NAM: AI captures of real tube amps (v0.2.3, supports A2)
      proteus # Neural network modeling (LSTM) by GuitarML
      lsp-plugins # Professional EQ, compression, IR loader (now available in CLAP)
      calf # Vintage-style effects
      dragonfly-reverb # High-quality algorithmic reverb
      gxplugins-lv2 # Guitarix project pedals as standalone LV2
      kapitonov-plugins-pack # Profile-based traditional amp modeling (VST3/LV2)
      chow-centaur # Klon Centaur emulation
      chow-phaser # Phaser emulation
      ratatouille-lv2 # Dual neural modeler (loads .nam, .json, .aidax)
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
