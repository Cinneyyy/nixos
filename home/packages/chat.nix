pkgs: with pkgs; [
    cinny-desktop
    whatsapp-electron
    (pkgs.writeShellScriptBin "signal-desktop" ''
        unset LD_LIBRARY_PATH
        ${signal-desktop}/bin/signal-desktop "$@"
    '')
]
