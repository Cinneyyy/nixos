_: let
    username = import ../../vars/username;
in {
    networking = {
        wireless.enable = true;
        networkmanager.enable = true;
    };

    users.extraGroups."networkmanager".members = [
        "${username}"
    ];
}
