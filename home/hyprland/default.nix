{ pkgs, ... }:

{
    imports = [
        ./hyprlock.nix
        ./hyprpaper.nix
    ];

    home.packages = with pkgs; [
        hyprpolkitagent
        hyprshutdown
        libnotify
        quickshell
        grim
        grimblast
        slurp
        wl-clipboard
        playerctl
    ];

    home.file = {
        ".config/hypr/hyprland".source = ./dotfiles/hyprland;
        ".config/hypr/hyprland.lua".source = ./dotfiles/hyprland.lua;
        ".config/hypr/restore_hyprlock.sh".source = ./dotfiles/restore_hyprlock.sh;
    };
}
