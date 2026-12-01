_: {
    imports = [
        ./hypridle.nix
    ];

    home.file.".config/hypr/host.lua".source = ./hypr/host.lua;
}
