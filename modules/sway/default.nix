{ pkgs, lib, config, ... }:

with lib;
let cfg = config.modules.sway;

in {
    options.modules.sway = { enable = mkEnableOption "sway"; };
    config = mkIf cfg.enable {
        home.file.".config/sway/status.sh".source = ./sway-status.sh;
        wayland.windowManager.sway = {
            enable = true;
            wrapperFeatures.gtk = true;
            config = rec {
                modifier = "Mod4";
                terminal = "foot";
                bars = [
                    {
                        position = "top";
                        statusCommand = "while ${config.home.homeDirectory}/.config/sway/status.sh; do sleep 0.5; done";
                    }
                ];
                # bindswitches =
                #     let
                #         laptop = "eDP-1";
                #     in
                #     {
                #         "lid:on" = {
                #             reload = true;
                #             locked = true;
                #             action = "output ${laptop} disable";
                #         };
                #         "lid:off" = {
                #             reload = true;
                #             locked = true;
                #             action = "output ${laptop} enable";
                #         };
                #     };
            };
        };
    };
}
