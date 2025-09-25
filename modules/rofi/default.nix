{ inputs, lib, config, pkgs, ... }:
with lib;
let
    cfg = config.modules.rofi;

in {
    options.modules.rofi = { enable = mkEnableOption "rofi"; };

    config = mkIf cfg.enable {
        programs.rofi = {
            enable = true;
        };
        home.file.".config/config.rasi".source = ./config.rasi;
        home.file.".config/theme.rasi".source = ./theme.rasi;
    };
}
