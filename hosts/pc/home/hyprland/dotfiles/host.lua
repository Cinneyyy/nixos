local hl = hl

numMonitors = 2

hl.monitor({
    output = "DP-3",
    mode = "1920x1080@60",
    position = "0x0",
    scale = 1,
})

hl.monitor({
    output = "HDMI-A-1",
    mode = "1920x1080@60",
    position = "1920x0",
    scale = 1,
})

-- Power shortcuts.
hl.bind("SUPER + INSERT", hl.dsp.exec_cmd(
    [[cvlc ~/.config/quickshell/sounds/cats/$(($RANDOM%8)).mp3 --gain 0.33 --play-and-exit]]
))
hl.bind("SUPER + HOME", hl.dsp.exec_cmd(
    [[hyprshutdown -t "Shutting down..." -p "shutdown now"]]
))
hl.bind("SUPER + PRIOR", hl.dsp.exec_cmd(
    [[hyprshutdown -t "Rebooting..." -p "reboot"]]
))
hl.bind("SUPER + DELETE", hl.dsp.exec_cmd(
    [[systemctl suspend]]
))
hl.bind("SUPER + END", hl.dsp.exec_cmd(
    [[pidof hyprlock || hyprlock]]
))
hl.bind("SUPER + NEXT", hl.dsp.exec_cmd(
    [[hyprshutdown -t "Logging out..."]]
))
