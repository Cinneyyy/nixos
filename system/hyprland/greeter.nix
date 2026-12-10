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
            user = "greeter";
            command = ""
                + "${./scripts/start-tuigreet.sh} "
                + "${pkgs.tuigreet}/bin/tuigreet "
                + "${username} "
                + "'uwsm start hyprland-uwsm.desktop' "
            ;
        };
    };
}
