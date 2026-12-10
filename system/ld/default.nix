{ pkgs, ... }: let
    libs = with pkgs; [
        (with dotnetCorePackages;
            combinePackages [
                sdk_8_0
                sdk_9_0
                sdk_10_0
                sdk_11_0
            ]
        )

        SDL2
        SDL2_image
        SDL2_ttf

        sdl3
        sdl3-image
        sdl3-ttf

        wayland
        wayland-protocols
        libdecor

        libdrm
        libgbm
        libGL

        libxkbcommon
        libX11
        libXext
        libxcursor
        libxi
        libxrandr
        libxcb
    ];
in {
    programs.nix-ld = {
        enable = true;
        libraries = libs;
    };

    environment.sessionVariables."LD_LIBRARY_PATH" = [
        "/run/current-system/sw/share/nix-ld/lib"
    ];
}
