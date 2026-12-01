{ pkgs, ... }: {
    home.packages = with pkgs; [
        # games
        dwarf-fortress
        mindustry
        (olympus.override {
            celesteWrapper = "steam-run";
        })

        # gui utils
        dvdstyler
        thunderbird

        # gui utils
        usbutils
    ];
}
