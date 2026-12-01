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
        ../cinny
        ../git
        ../theme
        ../packages/common
    ];

    home = {
        username = "${username}";
        homeDirectory = "/home/${username}";
    };
}
