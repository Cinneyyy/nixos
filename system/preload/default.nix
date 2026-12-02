_: let
    username = import ../../vars/username;
in {
    systemd.services.preload = {
        description = "Creates some symlinks and stuff on startup.";

        serviceConfig = {
            Type = "oneshot";
            RemainAfterExit = false;
        };

        script = ''
            ln -s /home/${username}/fs/alpha/docs/ /home/${username}/docs/
            ln -s /home/${username}/fs/alpha/projects/ /home/${username}/proj/
        '';
    };
}
