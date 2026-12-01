{ pkgs, ... }: {
    programs.nix-ld = {
        enable = true;
        libraries = []
            ++ import ./sets/dotnet.nix pkgs
            ++ import ./sets/sdl2.nix pkgs
            ++ import ./sets/sdl3.nix pkgs
            ++ import ./sets/wayland.nix pkgs
            ++ import ./sets/xorg.nix pkgs
        ;
    };
}
