pragma Singleton

import Quickshell;
import Quickshell.Io;
import QtQuick;

Singleton {
    id: root;

    property string cpuUsage: "0%";
    property string memUsage: "0%";
    property string networkInfo: "Disconnected";
    property string networkType: "disconnected";
    property string download: "0 B/s";
    property string upload: "0 B/s";
    property real prevDownload: 0;
    property real prevUpload: 0;
    property int batteryLevelRaw: 0;
    property string batteryLevel: "0%";
    property string batteryIcon: "󰂎";
    property bool batteryCharging: false;
    property string temperature: "0°C";
    property int minNetworkUnit: 0;
    property bool hasBattery: false;
    property var procs: QtObject {
        property int updateInterval: 1000;
        property bool cpu: true;
        property bool memory: true;
        property bool netStatus: true;
        property bool netSpeed: true;
        property bool battery: true;
        property bool temp: false;
    }

    // CPU Usage
    Process {
        id: cpuProc;
        command: ["sh", "-c", "top -bn1 | grep 'Cpu(s)' | sed 's/.*, *\\([0-9.]*\\)%* id.*/\\1/'"];
        running: true;

        stdout: StdioCollector {
            onStreamFinished: {
                // I am unsure of the space before the '%', since it's not there in the volume module, but it is before the units in the other SR modules. My justification for now is that there is a decimal here, that is not there in the volume module.
                root.cpuUsage = (100.0 - parseFloat(text.trim())).toFixed(1) + " %";
            }
        }
    }

    // Memory Usage
    Process {
        id: memProc;
        command: ["sh", "-c", "free | grep Mem | awk '{printf \"%.1f GiB\", ($3/(1024*1024))}'"];
        running: true;

        stdout: StdioCollector {
            onStreamFinished: {
                root.memUsage = text.trim();
            }
        }
    }

    // Network connection status
    Process {
        id: netProc;
        command: ["sh", "-c",
            `eth=$(nmcli -t -f type,state dev 2>/dev/null | grep '^ethernet:connected');
            if [ -n \"$eth\" ]; then
                echo 'ethernet:wired';
            else
                wifi=$(nmcli -t -f active,ssid dev wifi 2>/dev/null | grep '^yes' | cut -d: -f2);
                if [ -n \"$wifi\" ]; then
                    echo \"wifi:$wifi\";
                else
                    echo 'disconnected:';
                fi;
            fi`
        ];
        running: true;

        stdout: StdioCollector {
            onStreamFinished: {
                const result = text.trim();
                const colonIdx = result.indexOf(':');
                const type = result.substring(0, colonIdx);
                const info = result.substring(colonIdx + 1);
                root.networkType = type;
                root.networkInfo = info || "disconnected";
            }
        }
    }

    // Network speed
    Process {
        id: netspeedProc;
        command: ["sh", "-c",
            `iface=$(ip route show default | grep -E 'enp|wlp' | awk '{print $5; exit}');
            down=$(cat /sys/class/net/$iface/statistics/rx_bytes);
            up=$(cat /sys/class/net/$iface/statistics/tx_bytes);
            echo \"$down $up\"`
        ];
        running: true;

        stdout: SplitParser {
            onRead: data => {
                if(networkType === "disconnected") {
                    download = "-";
                    upload = "-";
                    return;
                }

                const parts = data.trim().split(/\s+/);
                let down = parseFloat(parts[0]);
                let up = parseFloat(parts[1]);
                if(prevDownload === 0) {
                    prevDownload = down
                    prevUpload = up
                }

                const prevDown = prevDownload;
                const prevUp = prevUpload;
                prevDownload = down;
                prevUpload = up;
                down -= prevDown;
                up -= prevUp;

                const mul = 1000.0 / procs.updateInterval;
                down *= mul;
                up += mul;

                const unitPrefixes = ["", "ki", "Mi", "Gi", "Ti"];
                let prefixIdx = minNetworkUnit;

                for(let i = 0; i < minNetworkUnit; i++) {
                    down /= 1024.0;
                }

                while(down >= 1024 && prefixIdx < unitPrefixes.length-1) {
                    prefixIdx++;
                    down /= 1024.0;
                }

                up /= Math.pow(1024, prefixIdx);

                download = down.toFixed(1) + " " + unitPrefixes[prefixIdx] + "B/s";
                upload = up.toFixed(1) + " " + unitPrefixes[prefixIdx] + "B/s";
            }
        }
    }

    Process {
        id: batteryExistsProc;
        command: ["sh", "-c", "ls /sys/class/power_supply/"];
        stdout: StdioCollector {
            onStreamFinished: {
                hasBattery = text.trim().length !== 0;
            }
        }
        running: true;
    }

    // Battery
    Process {
        id: batteryProc;
        command: ["sh", "-c", "printf '%s\\n%s' \"$(cat /sys/class/power_supply/BAT*/capacity 2>/dev/null || echo '99')\" \"$(cat /sys/class/power_supply/BAT*/status 2>/dev/null || echo 'Discharging')\""];
        running: true;

        stdout: StdioCollector {
            onStreamFinished: {
                const lines = text.trim().split("\n");
                const level = parseInt(lines[0]) || 0;
                const status = (lines[1] || "Discharging").trim();

                root.batteryLevelRaw = level;
                root.batteryLevel = level + "%";
                root.batteryCharging = status === "Charging";

                if(root.batteryCharging) root.batteryIcon = "";
                else if(level >= 95) root.batteryIcon = "󰁹";
                else if(level >= 85) root.batteryIcon = "󰂂";
                else if(level >= 75) root.batteryIcon = "󰂁";
                else if(level >= 65) root.batteryIcon = "󰂀";
                else if(level > 55) root.batteryIcon = "󰁿";
                else if(level >= 45) root.batteryIcon = "󰁾";
                else if(level >= 35) root.batteryIcon = "󰁽";
                else if(level > 20) root.batteryIcon = "󰁼";
                else if(level > 10) root.batteryIcon = "󰁻";
                else root.batteryIcon = "󰁺";
            }
        }
    }

    // Temperature
    Process {
        id: tempProc;
        command: ["sh", "-c", "sensors 2>/dev/null | grep -E 'Package id 0|Tctl' | head -1 | awk '{print $2}' | sed 's/+//' || echo 'N/A'"];
        running: true;

        stdout: StdioCollector {
            onStreamFinished: {
                root.temperature = text.trim() || "N/A";
            }
        }
    }

    // Update timer
    Timer {
        interval: procs.updateInterval;
        running: true;
        repeat: true;
        onTriggered: {
            if(procs.cpu) cpuProc.running = true;
            if(procs.memory) memProc.running = true;
            if(procs.netStatus) netProc.running = true;
            if(procs.netSpeed) netspeedProc.running = true;
            if(procs.battery && hasBattery) batteryProc.running = true;
            if(procs.temp) tempProc.running = true;
        }
    }
}
