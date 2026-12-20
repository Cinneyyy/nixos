import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Services.Pipewire
import QtQuick
import QtQuick.Layouts

Rectangle {
    required property real value;
    required property bool muted;
    required property var theme;
    required property bool show;
    required property string icon;

    width: 230;
    height: 44;
    radius: 25;
    color: theme.bgBase;
    border.color: theme.bgSurface;
    border.width: 2;
    visible: show;

    Behavior on opacity { NumberAnimation { duration: 150 } }

    RowLayout {
        anchors.fill: parent;
        anchors.topMargin: 0;
        anchors.bottomMargin: 0;
        anchors.leftMargin: 12;
        anchors.rightMargin: 12;
        spacing: 8;

        Text {
            text: Math.round(value * 100) + "%";
            color: muted ? theme.textMuted : theme.textPrimary;
            font.pixelSize: theme.fontSize;
            font.family: theme.font;
            Layout.alignment: Qt.AlignHCenter;
        }

        Rectangle {
            Layout.fillWidth: true;
            Layout.alignment: Qt.AlignVCenter;
            height: 9;
            radius: 8;
            color: theme.bgSurface;
            border.color: theme.bgSurface;
            border.width: 1;
            clip: true;

            Rectangle {
                anchors.bottom: parent.bottom;
                anchors.left: parent.left;
                anchors.top: parent.top;
                anchors.margins: 2;
                width: Math.max(0, (parent.width - 4) * Math.max(0, value));
                radius: 3;
                color: muted ? theme.textMuted : theme.accentPrimary;

                Behavior on height { NumberAnimation { duration: 100; easing.type: Easing.OutCubic } }
            }
        }

        Text {
            text: icon
            color: muted ? theme.textMuted : theme.accentPrimary;
            font.pixelSize: theme.iconFontSize;
            font.family: theme.font;
            Layout.alignment: Qt.AlignHCenter;
        }
    }
}
