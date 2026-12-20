import QtQuick;
import QtQuick.Layouts;

Rectangle {
    height: 24;
    width: timeDate.width + 16;
    radius: 12;
    color: root.theme.bgSurface;

    Row {
        id: timeDate;
        anchors.centerIn: parent;
        spacing: 8;

        Text {
            anchors.verticalCenter: parent.verticalCenter;
            text: TimeModuleService.timeString;
            color: root.theme.textPrimary;
            font.pixelSize: theme.fontSize;
            font.family: theme.font;
        }

        Seperator { }

        Text {
            anchors.verticalCenter: parent.verticalCenter;
            text: TimeModuleService.dateString;
            color: root.theme.textPrimary;
            font.pixelSize: theme.fontSize;
            font.family: theme.font;
        }
    }
}
