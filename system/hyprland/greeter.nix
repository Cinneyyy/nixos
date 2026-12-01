{ pkgs, ... }: let
    username = import ../../vars/username;
in {
    security.pam.services = {
        login.enableGnomeKeyring = true;
        greetd.enableGnomeKeyring = true;
    };

    services.greetd = {
        enable = true;
        settings.default_session = {
            # laptop option: --battery?
            # --user-menu?
            # --user ${user}?
            command = ''
                ${pkgs.tuigreet}/bin/tuigreet
                --time
                --user-menu
                --user '${username}'
                --greeting ':3'
                --asterisks
                --asterisks-char '*'
                --background 'doom'
            '';
            # command = "${pkgs.tuigreet}/bin/tuigreet --time --cmd 'uwsm start hyprland-uwsm.desktop'";
            user = "greeter";
        };
    };
}
