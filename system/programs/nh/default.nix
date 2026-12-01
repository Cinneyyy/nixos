_: {
    nix.settings.auto-optimise-store = true;

    programs.nh = {
        enable = true;
        clean = {
            enable = true;
            extraArgs = "--keep 3";
        };
    };
}
