{ pkgs, ... }: {
    environment.systemPackages = with pkgs; [
        alsa-utils
    ];

    security.rtkit.enable = true;

    services.pipewire = {
        enable = true;
        alsa.enable = true;
        pulse.enable = true;
        jack.enable = false;

        extraConfig.pipewire."92-audio-settings" = {
            "context.properties" = {
                "default.clock.rate" = 48000;
                "default.clock.quantum" = 1024;
                "default.clock.min-quantum" = 1024;
                "default.clock.max-quantum" = 1024;
            };
        };
    };
}
