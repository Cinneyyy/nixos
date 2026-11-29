_:

{
    imports = [
        ./hardware-configuration.nix
        ./../../configuration.nix
        ./tlp.nix
    ];

    services.keyd.keyboards.default.settings.main = {
        sysrq = "102nd";
    };

    services.logind.settings.Login = {
        HandleLidSwitch = "suspend";
        HandleLidSwitchExternalPower = "suspend";
    };

    # services.logind.settings.Login = {
    #     HandleLidSwitch = "hibernate";
    #     HandleLidSwitchExternalPower = "hibernate";
    # };

    # security.protectKernelImage = false;
}
