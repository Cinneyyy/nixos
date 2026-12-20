_: {
    nix.settings.auto-optimise-store = false;

    programs.nh = {
        enable = true;
        clean = {
            enable = false;
            extraArgs = "--keep 1";
        };
    };
}
