_: let
    username = import ../../../vars/username;
in {
    fileSystems."/home/${username}/fs/alpha" = {
        device = "/dev/disk/by-uuid/a651ae56-a816-428c-84b7-a3220d923e10";
        fsType = "ext4";
        options = [
            "users"
            "nofail"
            "exec"
            "x-gvfs-show"
            "noatime"
        ];
    };
}
