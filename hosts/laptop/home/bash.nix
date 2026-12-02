_: {
    programs.bash.shellAliases.battery = "echo $(cat /sys/class/power_supply/BAT*/capacity 2>/dev/null || echo 'err')";
}
