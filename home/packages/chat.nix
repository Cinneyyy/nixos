pkgs: with pkgs; [
    discord
    whatsapp-electron
    (pkgs.writeShellScriptBin "signal-desktop" ''
        unset LD_LIBRARY_PATH
        ${signal-desktop}/bin/signal-desktop "$@"
    '')
]
