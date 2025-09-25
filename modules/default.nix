{ inputs, pkgs, config, ... }:

{
    # DON'T TOUCH THIS UNLESS YOU KNOW WHAT YOU'RE DOING
    home.stateVersion = "25.05"; # Did you read the comment?

    # List of modules to be imported. Add your own modules to this list.
    imports = [
        ./firefox
        ./foot
        ./rofi
        ./sway
        ./git
	    ./packages
	    ./gamming
    ];
}
