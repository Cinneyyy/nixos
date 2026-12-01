{ pkgs, ... }: {
    services.hypridle = {
        enable = true;
        # package = pkgs.hypridle; # TODO: is this needed?
        settings = {
            general = {
                ignore_dbus_inhibit = false;
                ignore_systemd_inhibit = false;
                ignore_wayland_inhibit = false;
                lock_cmd = "pidof hyprlock || hyprlock";
                before_sleep_cmd = "loginctl lock-session";
                after_sleep_cmd = ''
                    hyprctl dispatch 'hl.dsp.dpms({ action = "enable", })'
                '';
            };
            listener = [
                {
                    timeout = 900;
                    on-timeout = "brightnessctl -s set 10";
                    on-resume = "brightnessctl -r";
                }
                {
                    timeout = 930;
                    on-timeout = "systemctl suspend";
                }
            ];
        };
    };
}
