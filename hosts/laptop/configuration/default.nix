_: {
    imports = [
        ./tlp.nix
        ./keyd.nix
        ./lid.nix
        ./trackpoint.nix
    ];

    networking.hostName = "laptop";

    system.stateVersion = "26.05";
}
