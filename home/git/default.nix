{ pkgs, ... }: let
    gitPkg = pkgs.git.override {
        withLibsecret = true;
        doInstallCheck = false;
    };
in {
    home.packages = with pkgs; [
        gcr_4 # TODO: move elsewhere
    ];

    services.gnome-keyring.enable = true;

    programs.git = {
        enable = true;
        package = gitPkg;
        settings = {
            user = {
                email = "cinneyyy@proton.me";
                name = "Cinneyyy";
            };
            credential.helper = "${gitPkg}/bin/git-credential-libsecret";
            init.defaultBranch = "main";
            push.autoSetupRemote = true;
            pull.rebase = false;
            core.editor = "nvim";
        };
    };
}
