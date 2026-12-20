import QtQuick;

Rectangle {
    property color iconColor: root.theme.accentPrimary;
    property var networkMenu;

    id: netStatusInfo;
    height: 24;
    width: netContent.width + 12;
    radius: 12;
    color: root.theme.bgSurface;

    Row {
        id: netContent;
        anchors.centerIn: parent;
        spacing: 6;

        TapHandler {
            enabled: networkMenu !== null && networkMenu !== undefined;
            acceptedButtons: Qt.LeftButton;
            cursorShape: Qt.PointingHandCursor;
            onTapped: networkMenu.toggle();
        }

        Text {
            anchors.verticalCenter: parent.verticalCenter;
            text: {
                if (SystemResourcesService.networkType === "ethernet") return "󰈀";
                if (SystemResourcesService.networkType === "wifi") return "󰖩";
                return "󰖪";
            }
            color: SystemResourcesService.networkType === "disconnected" ? root.theme.textMuted : iconColor;
            font.pixelSize: theme.iconFontSize;
            font.family: theme.iconFont;
        }
        Text {
            anchors.verticalCenter: parent.verticalCenter;
            text: SystemResourcesService.networkInfo;
            color: SystemResourcesService.networkType === "disconnected" ? root.theme.textMuted : root.theme.textPrimary;
            font.pixelSize: theme.fontSize;
            font.family: theme.font;
        }
    }
}
