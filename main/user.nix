{ config, pkgs, ... }:

{
    imports = [ ./modules/default.nix ];
    config.modules = {
        # gui
        firefox.enable = true;
        foot.enable = true;
        rofi.enable = true;
        sway.enable = true;

        # cli
        git.enable = true;

        # system
        packages.enable = true;
        gamming.enable = true;
    };
}