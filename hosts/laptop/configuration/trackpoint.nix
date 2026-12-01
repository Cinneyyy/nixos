_: {
    # see https://mynixos.com/nixpkgs/options/hardware.trackpoint
    hardware.trackpoint = {
        enable = true; # disabled to see when this config actually does anything
        device = "TPPS/2 Elan TrackPoint"; # TODO: im not sure tbh
        emulateWheel = true;
        sensitivity = 1;#50;
        speed = 1;#50;
        press_to_select = false;
    };
}
