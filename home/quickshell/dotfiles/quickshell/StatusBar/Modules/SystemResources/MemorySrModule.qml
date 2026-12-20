import QtQuick;

Rectangle {
    property color iconColor: root.theme.accentPrimary;

    id: memoryInfo;
    height: 24;
    width: memContent.width + 12;
    radius: 12;
    color: root.theme.bgSurface;

    Row {
        id: memContent;
        anchors.centerIn: parent;
        spacing: 6;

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
