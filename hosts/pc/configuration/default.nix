_: {
    imports = [
        ./keyd.nix
        ./pipewire-mic-fix.nix

        ../../../system/bluetooth
        ../../../system/printer
        ../../../system/programs/ausweisapp
    ];

    networking.hostname = "pc";

    system.stateVersion = "26.05";
}
