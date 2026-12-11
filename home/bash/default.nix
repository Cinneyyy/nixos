_: {
    programs.bash = {
        enable = true;
        historyFileSize = 100000;
        shellAliases = {
            nrs = "sudo nixos-rebuild switch --flake ~/nixos";

            ls = "ls --color -p";
            la = "ls --color -pA";
            ll = "ls --color -pAlh";
            lsl = "ls --color -plh";

            mkdir = "mkdir -p";

            gadd = "git add .";
            gcommit = "git add . && git commit -m";
            gpush = "git push -u";
            gpull = "git pull";
            gstatus = "git status";
            gdiff = "git diff";
            gclone = "git clone";

            nv = "nvim .";
            bashh = "nvim ~/.bash_history";
            dc = "cd ..";

            pwease = "sudo ";
            kys = "hyprshutdown -t 'Shutting down...' -p 'shutdown now'";
            sybau = "hyprshutdown -t 'Rebooting...' -p 'reboot'";

            dnr = "dotnet run";
            dnb = "dotnet build";

            ":3" = "sh -c 'cvlc ~/.config/quickshell/sounds/cats/$(($RANDOM%8)).mp3 --gain 0.33 --play-and-exit &> /dev/null & disown'";
        };
        bashrcExtra = ''
            if [ "$EUID" -eq 0 ]; then
                __prompt_color='\033[1;31m'
            else
                __prompt_color='\033[1;32m'
            fi

            PS1="\n\[$__prompt_color\][\t \u@\H \w]\$\[\033[0m\] "

            ffmeta() {
                ffmpeg -i "$1" -c copy -metadata title="$2" -metadata comment="" "$3"
            }

            mk() {
                mkdir "$1" && cd "$1"
            }

            eval "$(zoxide init bash)"
        ''
        + "\n" + builtins.readFile ./bashrc-scripts/cd-stack.sh;
    };
}
