import QtQuick;
import "..";

Rectangle {
    property color iconColor: root.theme.accentPrimary;
    property bool includeNetStatus: false;
    property int minUnit: 0;
    property var networkMenu;
    property bool showDownload: true;
    property bool showUpload: true;

    id: netSpeedInfo;
    height: 24;
    width: netspeedContent.width + 12;
    radius: 12;
    color: root.theme.bgSurface;

    onMinUnitChanged: SystemResourcesService.minNetworkUnit = minUnit;

    Row {
        id: netspeedContent;
        anchors.centerIn: parent;
        spacing: 6;

        // Download
        Text {
            visible: showDownload;
            anchors.verticalCenter: parent.verticalCenter;
            text: "↓";
            color: SystemResourcesService.networkType === "disconnected" ? root.theme.textMuted : iconColor;
            font.pixelSize: theme.iconFontSize;
            font.family: theme.iconFont;
        }
        Text {
            visible: showDownload;
            anchors.verticalCenter: parent.verticalCenter;
            text: SystemResourcesService.download;
            color: SystemResourcesService.networkType === "disconnected" ? root.theme.textMuted : root.theme.textPrimary;
            font.pixelSize: theme.fontSize;
            font.family: theme.font;
        }

        Seperator {
            visible: showDownload && (showUpload || includeNetStatus);
        }

        // Upload
        Text {
            visible: showUpload;
            anchors.verticalCenter: parent.verticalCenter;
            text: "↑";
            color: SystemResourcesService.networkType === "disconnected" ? root.theme.textMuted : iconColor;
            font.pixelSize: theme.iconFontSize;
            font.family: theme.iconFont;
        }
        Text {
            visible: showUpload;
            anchors.verticalCenter: parent.verticalCenter;
            text: SystemResourcesService.upload;
            color: SystemResourcesService.networkType === "disconnected" ? root.theme.textMuted : root.theme.textPrimary;
            font.pixelSize: theme.fontSize;
            font.family: theme.font;
        }

        // Net status
        Row {
            visible: includeNetStatus;
            spacing: 6;
            anchors.verticalCenter: parent.verticalCenter;

            Seperator {
                visible: showUpload && includeNetStatus;
            }

            Text {
                anchors.verticalCenter: parent.verticalCenter;
                text: {
                    if(SystemResourcesService.networkType === "ethernet") return "";
                    if(SystemResourcesService.networkType === "wifi") return "󰖩";
                    return "";
                }
                color: SystemResourcesService.networkType === "disconnected" ? root.theme.textMuted : iconColor;
                font.pixelSize: theme.iconFontSize - 2;
                font.family: theme.iconFont;
            }
            Text {
                anchors.verticalCenter: parent.verticalCenter;
                text: SystemResourcesService.networkInfo;
                color: SystemResourcesService.networkType === "disconnected" ? root.theme.textMuted : root.theme.textPrimary;
                font.pixelSize: theme.fontSize;
                font.family: theme.font;
            }

            TapHandler {
                enabled: networkMenu !== null && networkMenu !== undefined;
                acceptedButtons: Qt.LeftButton;
                cursorShape: Qt.PointingHandCursor;
                onTapped: networkMenu.toggle();
            }
        }
    }
}
