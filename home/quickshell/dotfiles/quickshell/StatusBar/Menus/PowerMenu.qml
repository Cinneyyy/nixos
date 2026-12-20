import QtQuick;
import QtQuick.Layouts;
import QtQuick.Controls;
import Quickshell;
import Quickshell.Io;
import Quickshell.Services.Pipewire;

PanelWindow {
    required property var theme;
    required property real statusHeight;
    required property int anchorIndex; // left, center, right
    required property int anchorMargin;
    required property bool topAnchored;

    id: powerMenu;
    color: "transparent";
    implicitWidth: 154;
    implicitHeight: 90;
    anchors.top: topAnchored;
    anchors.bottom: !topAnchored;
    margins.top: topAnchored ? statusHeight + 14 : 0;
    margins.bottom: !topAnchored ? statusHeight + 14 : 0;
    anchors.left: anchorIndex === 0;
    anchors.right: anchorIndex === 2;
    margins.left: anchorIndex === 0 ? anchorMargin / Quickshell.env("QT_SCALE_FACTOR") + 14 : 0;
    margins.right: anchorIndex === 2 ? anchorMargin / Quickshell.env("QT_SCALE_FACTOR") + 14 : 0;
    exclusionMode: ExclusionMode.Ignore;

    IpcHandler {
        target: "powerMenu";

        function toggle(): void {
            powerMenu.visible ^= true;
        }

        function set(visible: bool): void {
            powerMenu.visible = visible;
        }

        function get(): bool {
            return powerMenu.visible;
        }

        function getMargin(): int {
            return anchorMargin;
        }

        function setMargin(margin: int): void {
            volMixer.anchorMargin = margin;
        }

        function getAnchorIndex(): int {
            return volMixer.anchorIndex;
        }

        function setAnchorIndex(index: int): void {
            volMixer.anchorIndex = index;
        }
    }

    Rectangle {
        anchors.fill: parent;
        color: theme.bgBase;
        radius: 12;
        border.color: theme.bgSurface;
        border.width: 2;

        GridLayout {
            columns: 3;
            rows: 2;
            anchors.centerIn: parent;
            columnSpacing: 8;
            rowSpacing: 8;

            PowerMenuEntry {
                theme: powerMenu.theme;
                icon: "";
                command: "~/.theme/meow/play.sh";
                name: "Meow :3";
            }
            PowerMenuEntry {
                theme: powerMenu.theme;
                icon: "󰐥";
                command: "hyprctl eval 'hl.dispatch(hl.dsp.exec_cmd(\"hyprshutdown -t \\\"Shutting down...\\\" -p \\\"shutdown now\\\"\"))'";
                name: "Shut down";
            }
            PowerMenuEntry {
                theme: powerMenu.theme;
                icon: "";
                command: "hyprctl eval 'hl.dispatch(hl.dsp.exec_cmd(\"hyprshutdown -t \\\"Rebooting...\\\" -p \\\"reboot\\\"\"))'";
                name: "Restart";
            }

            PowerMenuEntry {
                theme: powerMenu.theme;
                icon: "󰤄";
                command: "systemctl suspend"
                name: "Suspend";
            }
            PowerMenuEntry {
                theme: powerMenu.theme;
                icon: "󰍁";
                command: "pidof hyprlock || hyprlock";
                name: "Lock";
            }
            PowerMenuEntry {
                theme: powerMenu.theme;
                icon: "󰗼";
                command: "hyprctl eval 'hl.dispatch(hl.dsp.exec_cmd(\"hyprshutdown -t \\\"Logging out...\\\"\"))'";
                name: "Log out";
            }
        }
    }
}
