{ pkgs, lib, config, ... }:

with lib;
let cfg = config.modules.gamming;
in {
    options.modules.gamming = { enable = mkEnableOption "gamming"; };
    config = mkIf cfg.enable {
    	home.packages = with pkgs; [
            lutris heroic bottles hydralauncher protonup mangohud
        ];

        hardware.opengl = {
            enable = true;
            driSupport = true;
            driSupport32Bit = true;
        };

        programs.steam.enable = true;
        programs.steam.gamescopeSession.enable = true;
        
        programs.gamemode.enable = true;

        home.sessionVariables = {
            STEAM_EXTRA_COMPAT_TOOLS_PATHS =
            ”\\\${HOME}/.steam/root/compatibilitytools.d”;
        };
    };
}
