import QtQuick;
import "..";

Rectangle {
    property color iconColor: root.theme.accentPrimary;

    id: cpuInfo;
    height: 24;
    width: cpuContent.width + 12;
    radius: 12;
    color: root.theme.bgSurface;

    Row {
        id: cpuContent;
        anchors.centerIn: parent;
        spacing: 6;

        Text {
            anchors.verticalCenter: parent.verticalCenter;
            text: "";
            color: iconColor;
            font.pixelSize: theme.iconFontSize;
            font.family: theme.iconFont;
        }
        Text {
            anchors.verticalCenter: parent.verticalCenter;
            text: SystemResourcesService.cpuUsage;
            color: root.theme.textPrimary;
            font.pixelSize: theme.fontSize;
            font.family: theme.font;
        }

        Seperator { }

        Text {
            anchors.verticalCenter: parent.verticalCenter;
            text: "";
            color: iconColor;
            font.pixelSize: theme.iconFontSize;
            // Disabled, because like it better without JetBrainsMono.
            // font.family: theme.font;
        }
        Text {
            anchors.verticalCenter: parent.verticalCenter;
            text: SystemResourcesService.memUsage;
            color: root.theme.textPrimary;
            font.pixelSize: theme.fontSize;
            font.family: theme.font;
        }
    }
}
