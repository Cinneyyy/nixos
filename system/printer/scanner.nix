{ pkgs, ... }: let
    username = import ../../vars/username;
in {
    hardware.sane = {
        enable = true;
        extraBackends = [
            pkgs.hplipWithPlugin
        ];
    };

    services.ipp-usb.enable = true;

    users.extraGroups = {
        "scanner".members = [
            "${username}"
        ];
        "lp".members = [
            "${username}"
        ];
    };
}
