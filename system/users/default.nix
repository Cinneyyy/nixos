_: let
    username = import ../../vars/username;
in
{
    users.users."${username}" = {
        isNormalUser = true;
        description = "${username}";
        extraGroups = [
            "wheel"
        ];
    };
}
