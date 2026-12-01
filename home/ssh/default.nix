_: {
    programs.ssh = {
        enable = true;
        enableDefaultConfig = false;
        settings = {}
            // import ./hosts/pi.nix
            // import ./hosts/pi.colin.monster.nix
        ;
    };
}
