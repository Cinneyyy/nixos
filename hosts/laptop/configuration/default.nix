_: {
    imports = [
        ./tlp.nix
        ./keyd.nix
        ./lid.nix
        ./trackpoint.nix
    ];

    networking.hostname = "laptop";

    system.stateVersion = "26.05";
}
