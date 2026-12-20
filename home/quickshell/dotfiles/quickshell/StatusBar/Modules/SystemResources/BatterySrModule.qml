import QtQuick;

Rectangle {
    property color iconColor: "#000000"

    id: batteryInfo;
    height: 24;
    width: battContent.width + 12;
    radius: 12;
    color: root.theme.bgSurface;
    visible: SystemResourcesService.hasBattery;

    Row {
        id: battContent;
        anchors.centerIn: parent;
        spacing: 6;

        Text {
            anchors.verticalCenter: parent.verticalCenter;
            text: SystemResourcesService.batteryIcon;
            color: {
                if(iconColor != "#000000") {
                    return iconColor;
                }
                else if(SystemResourcesService.batteryCharging) {
                    return root.theme.accentPrimary;
                }
                else if(SystemResourcesService.batteryLevelRaw > 30) {
                    return root.theme.batteryGood;
                }
                else if(SystemResourcesService.batteryLevelRaw > 15) {
                    return root.theme.batteryWarning;
                }
                else {
                    return root.theme.batteryCritical;
                }
            }
            font.pixelSize: theme.iconFontSize;
            font.family: theme.font;
        }
        Text {
            anchors.verticalCenter: parent.verticalCenter;
            text: SystemResourcesService.batteryLevel;
            color: root.theme.textPrimary;
            font.pixelSize: theme.fontSize;
            font.family: theme.font;
        }
    }
}
