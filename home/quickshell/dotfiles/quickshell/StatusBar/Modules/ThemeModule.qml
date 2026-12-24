import Quickshell;
import Quickshell.Io;
import Quickshell.Wayland;
import QtQuick;

Rectangle {
    property color iconColor: root.theme.accentPrimary;
    property bool active: true;
    property bool background: true;

    visible: true;
    id: themeMod;
    height: 24;
    width: 32;
    radius: 12;
    color: background ? root.theme.bgSurface : "transparent";

    Text {
        anchors.centerIn: parent;
        text: "󰏘";
        font.pixelSize: theme.iconFontSize + 2;
        font.family: theme.iconFont;
        color: iconColor;
    }

    MouseArea {
        anchors.fill: parent;
        cursorShape: Qt.PointingHandCursor;
        onClicked: Quickshell.execDetached(["/home/colin/.theme/cycle.sh"]);
    }
}
