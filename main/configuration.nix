{ config, pkgs, lib, ... }:

{
    # bootloader.
    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;
    boot.loader.timeout = 0;

    # network
    networking.hostName = "NixOS";
    networking.networkmanager.enable = true;
    networking.networkmanager.dns = "none";
    networking.nameservers = [ "1.1.1.1" "8.8.8.8" ];

    # polkit.
    security.polkit.enable = true;

    # keyring secrets vault.
    services.gnome.gnome-keyring.enable = true;
    
    #ly
    services.displayManager.ly.enable = true;

    # time zone.
    time.timeZone = "America/Sao_Paulo";

    # internationalisation
    i18n.defaultLocale = "en_US.UTF-8";
    i18n.extraLocaleSettings = {
        LC_ADDRESS = "pt_BR.UTF-8";
        LC_IDENTIFICATION = "pt_BR.UTF-8";
        LC_MEASUREMENT = "pt_BR.UTF-8";
        LC_MONETARY = "pt_BR.UTF-8";
        LC_NAME = "pt_BR.UTF-8";
        LC_NUMERIC = "pt_BR.UTF-8";
        LC_PAPER = "pt_BR.UTF-8";
        LC_TELEPHONE = "pt_BR.UTF-8";
        LC_TIME = "pt_BR.UTF-8";
    };

    # user
    users.users.stolen = {
        isNormalUser = true;
        description = "stolen";
        extraGroups = [ "wheel" "networkmanager" "audio" "video" ];
        shell = pkgs.fish;
    };
    programs.fish.enable = true;

    # stylix
    stylix.base16Scheme = {
        base00 = "0f1a0f";
        base01 = "1b2b1b";
        base02 = "263826";
        base03 = "334433";
        base04 = "88a088";
        base05 = "a8c0a8";
        base06 = "cfe7cf";
        base07 = "e8fbe8";
        base08 = "d95757";
        base09 = "e27d3a";
        base0A = "d4b945";
        base0B = "6fbf6f";
        base0C = "5ac2a8";
        base0D = "4d9baf";
        base0E = "b86fa9";
        base0F = "a35329";
    };
    stylix.image = ./wallpaper.png;
    stylix.cursor.package = nixpkgs.gruppled-black-cursors;
    stylix.fonts = {
        monospace = {
            package = pkgs.nerdfonts.override {fonts = ["JetBrainsMono"];};
            name = "JetBrainsMono Nerd Font Mono";
        };
        sansSerif = {
            package = pkgs.dejavu_fonts;
            name = "DejaVu Sans";
        };
        serif = {
            package = pkgs.dejavu_fonts;
            name = "DejaVu Serif";
        };
    };
    stylix.fonts.sizes = {
        applications = 12;
        terminal = 16;
        desktop = 10;
        popups = 10;
    };
    stylix.opacity = {
        applications = 1.0;
        terminal = 1.0;
        desktop = 1.0;
        popups = 1.0;
    };
    stylix.polarity = "dark";

    # keymap
    services.xserver.xkb = {
        layout = "br";
        variant = "";
    };
    console.keyMap = "br-abnt2";

    # Allow unfree packages
    nixpkgs.config.allowUnfree = true;

    # Remove stuff
    services.xserver.desktopManager.xterm.enable = false;

    # DO NOT TOUCH
    system.stateVersion = "25.05"; # Did you read the comment?
}