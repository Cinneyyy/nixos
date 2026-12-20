import Quickshell;
import Quickshell.Io;
import Quickshell.Wayland;
import QtQuick;

Rectangle {
    property color iconColor: root.theme.accentPrimary;
    property bool background: true;
    required property var powerMenu;
    readonly property var icons: ["⏻", "󰤄"];
    property int iconIndex: 0;

    visible: true;
    height: 24;
    width: 32;
    radius: 12;
    color: background ? root.theme.bgSurface : "transparent";

    Text {
        anchors.centerIn: parent;
        text: icons[iconIndex];
        font.pixelSize: theme.iconFontSize-1;
        font.family: theme.iconFont;
        color: iconColor;
    }

    MouseArea {
        anchors.fill: parent;
        cursorShape: Qt.PointingHandCursor;
        // acceptedButtons: Qt.LeftButton | Qt.RightButton;
        onClicked: click => {
            if(click.button === Qt.LeftButton) {
                powerMenu.visible ^= true;
            }
            // 'twas just for debugging
            // else {
            //     iconIndex = (iconIndex+1) % icons.length;
            // }
        }
    }
}
