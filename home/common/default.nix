_: let
    username = import ../../vars/username;
in {
    imports = [
        ../hyprland
        ../nvf
        ../ssh
        ../bash
        ../kitty
        ../hyfetch
        ../proton-vpn
        ../qbittorrent
        ../git
        ../theme
        ../packages/common
        ../nixcord
        ../quickshell
    ];

    home = {
        username = "${username}";
        homeDirectory = "/home/${username}";
    };
}
