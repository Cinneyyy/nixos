import QtQuick;
import QtQuick.Controls;
import Quickshell.Io;

Rectangle {
    required property var theme;
    required property string icon;
    required property string command;
    required property string name;
    property bool hovered;

    id: entry;
    color: theme.bgSurface;
    width: 40;
    height: 32;
    radius: 16;

    Text {
        id: text;
        text: icon;
        anchors.centerIn: parent;
        font.family: theme.iconFont;
        font.pixelSize: 22;
        color: theme.accentPrimary;
    }

    MouseArea {
        anchors.fill: parent;
        acceptedButtons: Qt.LeftButton;
        hoverEnabled: true;
        onDoubleClicked: {
            powerMenu.visible = false;
            commandProc.exec(["sh", "-c", command]);
        }
        cursorShape: Qt.PointingHandCursor;
        onEntered: [hovered, entry.color, text.color] = [true, theme.accentPrimary, theme.bgSurface];
        onExited: [hovered, entry.color, text.color] = [false, theme.bgSurface, theme.accentPrimary];

    }

    ToolTip {
        visible: hovered;
        text: name;
        implicitHeight: 32;
        horizontalPadding: 12;
        background.visible: false;

        contentItem: Rectangle {
            anchors.fill: parent;
            color: theme.bgBase;
            border.color: theme.bgSurface;
            border.width: 2;
            radius: 16;

            Text {
                anchors.centerIn: parent;
                text: name;
                horizontalAlignment: Text.AlignHCenter;
                font.pixelSize: theme.fontSize;
                font.family: theme.font;
                color: theme.textPrimary;
            }
        }
    }

    Process {
        id: commandProc;
        running: false;
    }
}
