import QtQuick;

Rectangle {
    property color iconColor: root.theme.accentPrimary;

    id: tempInfo;
    height: 24;
    width: tempContent.width + 12;
    radius: 12;
    color: root.theme.bgSurface;

    Row {
        id: tempContent;
        anchors.centerIn: parent;
        spacing: 6;

        Text {
            anchors.verticalCenter: parent.verticalCenter;
            text: "󰔏";
            color: iconColor;
            font.pixelSize: theme.iconFontSize;
            font.family: theme.font;
        }
        Text {
            anchors.verticalCenter: parent.verticalCenter;
            text: SystemResourcesService.temperature;
            color: root.theme.textPrimary;
            font.pixelSize: theme.fontSize;
            font.family: theme.font;
        }
    }
}
