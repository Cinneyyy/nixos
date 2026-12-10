{ pkgs, ...}: {
    home.pointerCursor = {
        enable = true;
        gtk.enable = true;
        package = pkgs.adwaita-icon-theme;
        name = "Adwaita";
        size = 16;
    };
}
