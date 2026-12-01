_: {
    services.logind.settings.Login = {
        HandleLidSwitch = "suspend"; #"hibernate";
        HandleLidSwitchExternalPower = "suspend"; #"hibernate";
    };

    # security.protectKernelImage = false;
}
