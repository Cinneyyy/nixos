import Quickshell;
import Quickshell.Io;
import Quickshell.Wayland;
import QtQuick;

Rectangle {
    required property var window;
    property color iconColor: root.theme.accentPrimary;
    property bool active: true;
    property bool background: true;

    visible: true;
    id: caffeine;
    height: 24;
    width: 32;
    radius: 12;
    color: background ? root.theme.bgSurface : "transparent";

    IpcHandler {
        target: "caffeine";

        function toggle(): void {
            caffeine.active ^= true;
        }

        function get(): bool {
            return caffeine.active;
        }

        function set(active: bool): void {
            caffeine.active = active;
        }
    }

    IdleInhibitor {
        enabled: active;
        window: window;
    }

    Text {
        anchors.centerIn: parent;
        text: active ? "󰅶" : "󰾪";
        font.pixelSize: theme.iconFontSize;
        font.family: theme.iconFont;
        color: iconColor;
    }

    MouseArea {
        anchors.fill: parent;
        cursorShape: Qt.PointingHandCursor;
        onClicked: active ^= true;
    }
}
