{ pkgs, ... }: {
    home.packages = []
        ++ import ../cli-utils.nix pkgs
        ++ import ../gui-utils.nix pkgs
        ++ import ../development.nix pkgs
        ++ import ../games.nix pkgs
        ++ import ../chat.nix pkgs
    ;
}
