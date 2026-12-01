{ pkgs, ... }: {
    gtk = {
        enable = true;
        theme = {
            package = pkgs.flat-remix-gtk;
            name = "Flat-Remix-GTK-Violet-Dark";
        };
        colorScheme = "dark";
        iconTheme = {
            package = pkgs.adwaita-icon-theme;
            name = "Adwaita";
        };
    };
}
