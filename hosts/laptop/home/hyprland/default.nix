_: {
    imports = [
        ./hypridle.nix
    ];

    home.file.".config/hypr/host.lua".source = ./dotfiles/host.lua;
}
