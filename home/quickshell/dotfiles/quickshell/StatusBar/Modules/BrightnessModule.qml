import Quickshell;
import QtQuick;
import QtQuick.Layouts;
import Quickshell.Hyprland;
import Quickshell.Widgets;
import Quickshell.Services.SystemTray;
import Quickshell.Io;
import Quickshell.Services.Mpris;
import Quickshell.Services.Pipewire;

Rectangle {
    property color iconColor: root.theme.accentPrimary;

    height: 24;
    width: brightContent.width + 12;
    radius: 12;
    color: root.theme.bgSurface;
    visible: brightnessFile.path !== "";

    // Brightness state
    property real brightnessValue: 0;
    property real brightnessMax: 1;

    FileView {
        id: brightnessFile;
        path: "";
        watchChanges: true;
        onFileChanged: brightnessReadProc.running = true;
    }

    Process {
        id: brightnessReadProc;
        command: ["brightnessctl", "get"];
        running: false;
        stdout: StdioCollector {
            onStreamFinished: {
                const val = parseInt(text.trim());
                if (!isNaN(val) && brightnessMax > 0)
                    brightnessValue = val / brightnessMax;
            }
        }
    }

    Process {
        id: brightnessSetProc;
        running: false;
    }

    Process {
        id: backlightDiscovery;
        command: ["sh", "-c", "p=$(ls -d /sys/class/backlight/*/brightness 2>/dev/null | head -1); [ -n \"$p\" ] && echo \"$p\" && cat \"${p%brightness}max_brightness\""];
        running: true;
        stdout: StdioCollector {
            onStreamFinished: {
                const lines = text.trim().split("\n");
                if (lines.length >= 2) {
                    const max = parseInt(lines[1]);
                    if (!isNaN(max) && max > 0) brightnessMax = max;
                    brightnessFile.path = lines[0];
                    brightnessReadProc.running = true;
                }
            }
        }
    }

    Row {
        id: brightContent;
        anchors.centerIn: parent;
        spacing: 6;

        Text {
            anchors.verticalCenter: parent.verticalCenter;
            text: "󰃠";
            color: iconColor;
            font.pixelSize: theme.iconFontSize;
            font.family: theme.iconFont;
        }

        Text {
            anchors.verticalCenter: parent.verticalCenter;
            text: Math.round(brightnessValue * 100) + "%";
            color: root.theme.textPrimary;
            font.pixelSize: theme.fontSize;
            font.family: theme.font;
        }
    }

    MouseArea {
        anchors.fill: parent;
        cursorShape: Qt.PointingHandCursor;
        onWheel: (wheel) => {
            brightnessSetProc.command = wheel.angleDelta.y > 0
                ? ["brightnessctl", "set", "5%+"]
                : ["brightnessctl", "set", "5%-"];
            brightnessSetProc.running = true;
        }
    }
}
