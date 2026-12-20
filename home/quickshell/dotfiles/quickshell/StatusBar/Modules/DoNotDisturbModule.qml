import Quickshell;
import Quickshell.Io;
import Quickshell.Wayland;
import QtQuick;

Rectangle {
    property color iconColor: root.theme.accentPrimary;
    property bool active: false;
    property bool background: true;

    visible: true;
    id: doNotDisturb;
    height: 24;
    width: 32;
    radius: 12;
    color: background ? root.theme.bgSurface : "transparent";

    IpcHandler {
        target: "doNotDisturb";

        function toggle(): void {
            doNotDisturb.active ^= true;
        }

        function get(): bool {
            return doNotDisturb.active;
        }

        function set(active: bool): void {
            doNotDisturb.active = active;
        }
    }

    Process {
        id: ipcCallDndSet;
        command: [ "sh", "-c", "qs ipc call notifications dndSet " + active ];
        running: false;
    }

    Process {
        id: ipcCallDismissAll;
        command: [ "sh", "-c", "qs ipc call notifications dismissAll" ];
        running: false;
    }

    Text {
        anchors.centerIn: parent;
        text: active ? "󰂛" : "󰂚";
        font.pixelSize: theme.iconFontSize;
        font.family: theme.iconFont;
        color: iconColor;
    }

    MouseArea {
        anchors.fill: parent;
        cursorShape: Qt.PointingHandCursor;
        acceptedButtons: Qt.LeftButton | Qt.RightButton;
        onClicked: evt => {
            if(evt.button === Qt.LeftButton) {
                active ^= true;
                ipcCallDndSet.running = true;
            }
            else if(evt.button === Qt.RightButton) {
                ipcCallDismissAll.running = true;
            }
        }
    }
}
