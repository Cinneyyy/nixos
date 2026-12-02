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
            user = "greeter";
            command = ""
                + "${pkgs.tuigreet}/bin/tuigreet "
                + "--time "
                + "--user '${username}' "
                + "--asterisks "
                + "--asterisks-char '*' "
                + "--background 'doom' "
                + "--battery "
                + "--greeting \"$(${./scripts/random_greeting.sh})\" "
            ;
        };
    };
}
