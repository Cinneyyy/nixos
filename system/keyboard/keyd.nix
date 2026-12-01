{ pkgs, ... }: {
    environment.systemPackages = with pkgs; [
        keyd
    ];

    services.keyd = {
        enable = true;
        keyboards.default = {
            ids = [
                "*"
            ];
            settings.main = {
                z = "y";
                y = "z";

                capslock = "esc";
            };
        };
    };
}
