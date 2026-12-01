_: {
    nix.settings.experimental-features = [
        "nix-command"
        "flakes"
    ];

    security.polkit.enable = true;
}
