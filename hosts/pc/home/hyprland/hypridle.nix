{ pkgs, ... }: {
    services.hypridle = {
        enable = true;
        package = pkgs.hypridle; # TODO: is this needed?
        settings = {
            general = {
                ignore_dbus_inhibit = false;
                ignore_systemd_inhibit = false;
                ignore_wayland_inhibit = false;
                lock_cmd = "pidof hyprlock || hyprlock";
            };
            listener = [
                {
                    timeout = 600;
                    on-timeout = "loginctl lock-session";
                }
            ];
        };
    };
}
