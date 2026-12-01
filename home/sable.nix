{ pkgs, sable, ... }:

let
    sablePkgs = sable.packages.${pkgs.system};
in {
    home.packages = [
        sablePkgs.sable
        sablePkgs.sable-unwrapped
        sablePkgs.sable-desktop
    ];
}
