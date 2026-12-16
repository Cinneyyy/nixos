_: {
    programs.bash = {
        enable = true;
        historyFileSize = 100000;
        shellOptions = [
            "histappend"
            "extglob"
            "globstar"
            "checkjobs"
            "autocd"
        ];
        shellAliases = {
            nrs = "sudo nixos-rebuild switch --flake ~/nixos";

            ls = "ls --color -p";
            la = "ls --color -pA";
            ll = "ls --color -pAlh";
            lsl = "ls --color -plh";

            mkdir = "mkdir -p";
            ".." = "cd ..";

            gadd = "git add .";
            gcommit = "git add . && git commit -m";
            gpush = "git push -u";
            gpull = "git pull";
            gstatus = "git status";
            gdiff = "git diff";
            gclone = "git clone";
            glog = "git log";

            nv = "nvim .";
            bashh = "nvim ~/.bash_history";

            kys = "hyprshutdown -t 'Shutting down...' -p 'shutdown now'";
            stfu = "hyprshutdown -t 'Rebooting...' -p 'reboot'";

            dnr = "dotnet run";
            dnb = "dotnet build";

            ":3" = "~/.theme/meow/play.sh";
        };
        bashrcExtra = ''
            ffmeta() {
                ffmpeg -i "$1" -c copy -metadata title="$2" -metadata comment="" "$3"
            }

            mk() {
                mkdir "$1" && cd "$1"
            }

            eval "$(zoxide init bash)"
        ''
            + "\n" + builtins.readFile ./bashrc-scripts/ps1.sh
            + "\n" + builtins.readFile ./bashrc-scripts/cd-stack.sh
            + "\n" + builtins.readFile ./bashrc-scripts/fclipboard.sh
        ;
    };
}
