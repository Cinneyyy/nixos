_: {
    nixpkgs.config.allowUnfree = true;

    programs = {
        steam.enable = true;
        gamemode.enable = true;
    };
}
