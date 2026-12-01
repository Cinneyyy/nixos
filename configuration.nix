_:

{
    imports = [
        ./modules/file-systems.nix
        ./modules/locale.nix
        ./modules/keyboard.nix
        ./modules/pipewire.nix
        ./modules/users.nix # Also sets up home-manager.
        ./modules/hyprland.nix
        ./modules/system-packages.nix
        ./modules/auto-cleanup.nix # Manages automatic system upgrades and garbage collection.
        ./modules/fonts.nix
        ./modules/nix-ld.nix
        ./modules/bluetooth.nix
        ./modules/scanner.nix
        ./modules/virtualisation.nix
    ];

    boot = {
        loader = {
            systemd-boot.enable = true;
            efi.canTouchEfiVariables = true;
        };
        extraModprobeConfig = "options snd_hda_intel power_save=0";
    };

    networking = {
        hostName = "nix";
        wireless.enable = true;
        networkmanager.enable = true;
    };

    services.printing.enable = true;

    nix.settings.experimental-features = "nix-command flakes";

    security.polkit.enable = true;

    # Don't change!!
    system.stateVersion = "26.05";
}
