_: let
    username = import ../../vars/username;
in {
    virtualisation.virtualbox.host.enable = true;

    users.extraGroups."vboxusers".members = [
        "${username}"
    ];
}
