_: {
    # see https://mynixos.com/nixpkgs/options/hardware.trackpoint
    # TODO: fix this?
    hardware.trackpoint = {
        enable = true;
        device = "TPPS/2 Elan TrackPoint";
        sensitivity = 50;
        speed = 50;
        emulateWheel = true;
        press_to_select = true;
    };
}
