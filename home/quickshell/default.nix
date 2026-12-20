{ pkgs, ... }: {
    home.packages = with pkgs; [
        quickshell
    ];

    home.file.".config/quickshell".source = ./dotfiles/quickshell;
}
