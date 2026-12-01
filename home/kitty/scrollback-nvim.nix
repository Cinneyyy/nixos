{ pkgs, ... }: {
    programs.kitty = {
        settings = {
            allow_remote_control = "socket-only";
            listen_on = "unix:/tmp/kitty";
        };
        extraConfig = ''
            action_alias kitty_scrollback_nvim kitten ${pkgs.vimPlugins.kitty-scrollback-nvim}/python/kitty_scrollback_nvim.py
        '';
    };
}
