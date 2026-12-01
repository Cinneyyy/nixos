_: let
    username = import ../vars/username;
in
{
    users.users."${username}" = {
        isNormalUser = true;
        description = "${username}";
        extraGroups = [
            "wheel" # use sudo
            "networkmanager" # TODO: document
        ];
    };

    # TODO: needed?
    # home-manager = {
    #     useUserPackages = true;
    #     useGlobalPkgs = true;
    #     backupFileExtension = "backup";
    # };
}
